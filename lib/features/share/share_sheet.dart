import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import '../../core/utils/l10n_ext.dart';
import '../archive/data/archive_service.dart';
import '../pc_share/application/pc_link_service.dart';

const _ch = MethodChannel('dev.nova.nova_file_manager/storage');

/// "Share": send [paths] through apps, over Bluetooth, save a copy
/// (phone, SD card, Google Drive… via the system picker) or send to the
/// paired computer — the last one only when a computer is paired.
/// Folders are zipped first, because apps accept only files.
Future<void> showShareSheet(BuildContext context, List<String> paths) async {
  if (paths.isEmpty) return;
  final link = context.read<PcLinkService>();
  final choice = await showModalBottomSheet<String>(
    context: context,
    showDragHandle: true,
    builder: (sheet) {
      final tr = l10n(sheet);
      Widget item(String v, IconData icon, String title, String subtitle) =>
          ListTile(
            leading: Icon(icon),
            title: Text(title),
            subtitle: Text(subtitle),
            onTap: () => Navigator.pop(sheet, v),
          );
      return SafeArea(
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                title: Text(
                  tr.share,
                  style: Theme.of(sheet).textTheme.titleMedium,
                ),
                subtitle: Text(
                  paths.length == 1
                      ? _name(paths.first)
                      : tr.selectedCount(paths.length),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              item('apps', Icons.share, tr.shareApps, tr.shareAppsNote),
              item(
                'bluetooth',
                Icons.bluetooth,
                'Bluetooth',
                tr.shareBluetoothNote,
              ),
              item('save', Icons.save_alt, tr.shareSave, tr.shareSaveNote),
              if (link.isPaired)
                ListenableBuilder(
                  listenable: link,
                  builder: (_, _) => item(
                    'pc',
                    Icons.desktop_windows_outlined,
                    tr.shareToPc,
                    link.status == PcLinkStatus.online
                        ? tr.shareToPcNote
                        : tr.shareToPcOffline,
                  ),
                ),
            ],
          ),
        ),
      );
    },
  );
  if (choice == null || !context.mounted) return;
  final tr = l10n(context);
  final messenger = ScaffoldMessenger.of(context);
  void say(String s) => messenger
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(content: Text(s)));

  try {
    final files = await _asFiles(context, paths);
    if (files.isEmpty) return;
    switch (choice) {
      case 'apps':
        await _ch.invokeMethod<bool>('shareFiles', {'paths': files});
      case 'bluetooth':
        final ok = await _ch.invokeMethod<bool>('shareBluetooth', {
          'paths': files,
        });
        if (ok != true) say(tr.shareNoBluetooth);
      case 'save':
        final n = await _ch.invokeMethod<int>('saveFiles', {'paths': files});
        if (n != null && n > 0) say(tr.shareSaved(n));
      case 'pc':
        if (!context.mounted) return;
        final sent = await _withProgress<int>(
          context,
          tr.shareSending,
          (progress) => link.sendFiles(files, onProgress: progress),
        );
        if (sent != null) say(tr.shareSentToPc(sent));
    }
  } on SendToPcUnsupported {
    say(tr.shareUpdatePc);
  } catch (e) {
    say(
      choice == 'pc'
          ? tr.shareToPcFailed
          : tr.shareFailed(e is PlatformException ? e.message ?? '' : '$e'),
    );
  }
}

String _name(String p) => p.substring(p.lastIndexOf('/') + 1);

/// Folders become `<name>.zip` in the cache; files pass through.
Future<List<String>> _asFiles(BuildContext context, List<String> paths) async {
  if (!paths.any(FileSystemEntity.isDirectorySync)) return paths;
  final out = await _withProgress<List<String>>(
    context,
    l10n(context).shareZipping,
    (_) async {
      final base = Directory('${Directory.systemTemp.path}/nova_share');
      await base.create(recursive: true);
      // The receiving app may still be reading a recent ZIP — drop only
      // those older than a day.
      final old = DateTime.now().subtract(const Duration(days: 1));
      for (final e in base.listSync()) {
        if (e.statSync().modified.isBefore(old)) {
          e.deleteSync(recursive: true);
        }
      }
      final dir = await base.createTemp('z');
      final files = <String>[];
      for (final p in paths) {
        if (!FileSystemEntity.isDirectorySync(p)) {
          files.add(p);
          continue;
        }
        final zip = '${dir.path}/${_name(p)}.zip';
        final err = await ArchiveService.createZip([p], zip);
        if (err != null) throw err;
        files.add(zip);
      }
      return files;
    },
  );
  return out ?? const [];
}

/// Runs [job] behind a small non-dismissible progress dialog.
Future<T?> _withProgress<T>(
  BuildContext context,
  String title,
  Future<T> Function(void Function(double) progress) job,
) async {
  final value = ValueNotifier<double?>(null);
  final nav = Navigator.of(context, rootNavigator: true);
  final route = DialogRoute<void>(
    context: context,
    barrierDismissible: false,
    builder: (_) => PopScope(
      canPop: false,
      child: AlertDialog(
        title: Text(title),
        content: ValueListenableBuilder<double?>(
          valueListenable: value,
          builder: (_, v, _) => Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              LinearProgressIndicator(value: v),
              if (v != null) ...[
                const SizedBox(height: 8),
                Text('${(v * 100).floor()} %'),
              ],
            ],
          ),
        ),
      ),
    ),
  );
  unawaited(nav.push(route));
  try {
    return await job((v) => value.value = v);
  } finally {
    if (route.isActive) nav.removeRoute(route);
  }
}
