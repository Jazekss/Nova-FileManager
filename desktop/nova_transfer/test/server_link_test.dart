import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:nova_link/nova_link.dart'
    show PairingHost, PairError, LanStream;
import 'package:nova_transfer/lan_crypto.dart';
import 'package:nova_transfer/server.dart';

/// End-to-end checks of the link features the phone relies on:
/// UDP discovery, clock-skew hint on 403, heartbeat-safe /api/pair with
/// host rewrite, and the PC-side "disconnect" kick.
void main() {
  late PairServer server;
  final changes = <String?>[];
  const token = '00112233445566778899aabbccddeeff';

  setUpAll(() async {
    server = PairServer(token: token, onPhoneChanged: changes.add);
    await server.start();
  });
  tearDownAll(() => server.stop());

  Uri signed(String method, String path, {int skew = 0}) {
    final params = {'nonce': LanCrypto.nonce()};
    final ts = LanCrypto.now() + skew;
    final sig = LanCrypto.sign(token, method, path, ts, params);
    return Uri.parse('http://127.0.0.1:${server.port}$path')
        .replace(queryParameters: {...params, 'ts': '$ts', 'sig': sig});
  }

  Future<Map<String, dynamic>> pair(String? url) async {
    final body = await LanCrypto.seal(
      token,
      utf8.encode(jsonEncode({'phoneUrl': url})),
    );
    final res = await http.post(signed('POST', '/api/pair'), body: body);
    expect(res.statusCode, 200);
    final plain = await LanCrypto.open(token, res.bodyBytes);
    return jsonDecode(utf8.decode(plain!)) as Map<String, dynamic>;
  }

  test('pair link carries a usable host', () {
    expect(server.pairUrl, startsWith('novapair://'));
    expect(server.ip, isNotNull);
  });

  test('UDP discovery answers with pair id and port', () async {
    if (server.port != PairServer.preferredPort) {
      markTestSkipped('another Nova Transfer instance owns the ports');
      return;
    }
    final sock = await RawDatagramSocket.bind(InternetAddress.anyIPv4, 0);
    final reply = Completer<String>();
    sock.listen((e) {
      final dg = sock.receive();
      if (dg != null && !reply.isCompleted) {
        reply.complete(utf8.decode(dg.data));
      }
    });
    sock.send(
      utf8.encode(LanCrypto.discoverProbe),
      InternetAddress.loopbackIPv4,
      LanCrypto.discoveryPort,
    );
    final msg = await reply.future.timeout(const Duration(seconds: 3));
    sock.close();
    expect(msg.split('|'), [
      'NOVA_HERE',
      LanCrypto.pairId(token),
      '${server.port}',
      isNotEmpty,
    ]);
  });

  test('skewed clock gets 403 with server time header', () async {
    final res = await http.get(signed('GET', '/api/info', skew: -3600));
    expect(res.statusCode, 403);
    final t = int.parse(res.headers[LanCrypto.timeHeader]!);
    expect((t - LanCrypto.now()).abs(), lessThan(5));
    final ok = await http.get(signed('GET', '/api/info'));
    expect(ok.statusCode, 200);
    expect(server.phoneOnline, isTrue);
  });

  test('heartbeat /api/pair rewrites host and only fires on change', () async {
    changes.clear();
    await pair('http://10.99.99.99:5555?k=abc');
    await pair('http://10.99.99.99:5555?k=abc');
    await pair('http://192.168.1.50:5555?k=abc'); // same after rewrite
    expect(changes, ['http://127.0.0.1:5555?k=abc']);
    expect(server.phoneUrl, 'http://127.0.0.1:5555?k=abc');
  });

  test(
    'disconnect kicks the next heartbeat, fresh pairing clears it',
    () async {
      server.kickPhone();
      expect((await pair(null))['unpair'], isTrue);
      expect((await pair(null))['unpair'], isNull);

      server.kickPhone();
      await http.get(signed('GET', '/api/info')); // re-pair probe
      expect((await pair(null))['unpair'], isNull);
    },
  );

  test('manual address + code pairing hands over the token', () async {
    final code = server.pairCode;
    await expectLater(
      PairingHost.join(
        host: '127.0.0.1',
        port: server.port,
        code: 'AAAA-AAAA-AAAA',
        myId: 'p',
        myName: 'Phone',
        kind: 'phone',
      ),
      throwsA(isA<PairError>()),
    );
    final r = await PairingHost.join(
      host: '127.0.0.1',
      port: server.port,
      code: code,
      myId: 'p',
      myName: 'Phone',
      kind: 'phone',
    );
    expect(r.extra['token'], token);
    expect(server.pairCode, isNot(code)); // single use
  });

  test(
    'install-on-phone: heartbeat offers the APK, /api/push streams it once',
    () async {
      final apk = File(
        '${Directory.systemTemp.path}${Platform.pathSeparator}nova_test.apk',
      )..writeAsBytesSync(List.generate(300000, (i) => i % 251));
      server.pushApk(apk.path);
      final hb = await pair(null);
      final inst = hb['install'] as Map<String, dynamic>;
      expect(inst['name'], 'nova_test.apk');
      final params = {'nonce': LanCrypto.nonce(), 'id': inst['id'] as String};
      final ts = LanCrypto.now();
      final sig = LanCrypto.sign(token, 'GET', '/api/push', ts, params);
      final uri = Uri.parse('http://127.0.0.1:${server.port}/api/push')
          .replace(queryParameters: {...params, 'ts': '$ts', 'sig': sig});
      final res = await LanStream.get(uri);
      expect(res.statusCode, 200);
      final bytes = await LanStream.readAll(token, res);
      expect(bytes.length, 300000);
      expect(server.pushPending, isFalse);
      expect((await pair(null))['install'], isNull);
      apk.deleteSync();
    },
  );

  test(
    'send to computer: streamed file is saved, bad ones leave nothing',
    () async {
      final dir = Directory.systemTemp.createTempSync('nova_recv');
      final src = File('${dir.path}${Platform.pathSeparator}src.bin')
        ..writeAsBytesSync(List.generate(600000, (i) => i % 251));
      final box = Directory('${dir.path}${Platform.pathSeparator}in');
      final got = <String>[];
      server
        ..receiveDir = (() => box.path)
        ..onReceived = got.add;

      Future<int> send(String name, Stream<List<int>> body) async {
        final params = {'nonce': LanCrypto.nonce(), 'name': name};
        final ts = LanCrypto.now();
        final sig = LanCrypto.sign(token, 'POST', '/api/send', ts, params);
        final uri = Uri.parse('http://127.0.0.1:${server.port}/api/send')
            .replace(queryParameters: {...params, 'ts': '$ts', 'sig': sig});
        final req = await HttpClient().postUrl(uri);
        await req.addStream(body);
        final res = await req.close();
        await res.drain<void>();
        return res.statusCode;
      }

      expect(await send('foto ā.bin', LanStream.sealFile(token, src)), 200);
      expect(await send('foto ā.bin', LanStream.sealFile(token, src)), 200);
      expect(got.map((e) => e.split(Platform.pathSeparator).last), [
        'foto ā.bin',
        'foto ā (1).bin',
      ]);
      expect(File(got.first).readAsBytesSync(), src.readAsBytesSync());

      // Truncated stream and a wrong key are refused, no partial file.
      final frames = await LanStream.sealFile(token, src).toList();
      expect(await send('x.bin', Stream.fromIterable(frames.take(1))), 500);
      // (The server may drop the connection before the body is complete.)
      final wrong = await send(
        'x.bin',
        LanStream.sealFile('wrong', src),
      ).catchError((_) => 500);
      expect(wrong, 500);
      // The name can't escape the folder.
      expect(await send('../../evil.bin', LanStream.sealFile(token, src)), 200);
      expect(File(got.last).parent.path, box.path);
      expect(box.listSync().length, 3);
      dir.deleteSync(recursive: true);
    },
  );
}
