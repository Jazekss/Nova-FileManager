import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nova_file_manager/core/platform/storage_platform.dart';
import 'package:nova_file_manager/core/settings/settings_controller.dart';
import 'package:nova_file_manager/features/analyzer/presentation/analyzer_screen.dart';
import 'package:nova_file_manager/features/file_manager/application/file_browser_controller.dart';
import 'package:nova_file_manager/l10n/generated/app_localizations.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'file_browser_controller_test.dart' show FakeStoragePlatform;

void main() {
  testWidgets('analyzer finishes its scan and lists every part', (t) async {
    SharedPreferences.setMockInitialValues({});
    t.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      const MethodChannel('dev.nova.nova_file_manager/storage'),
      (c) async => c.method == 'appsTotals'
          ? {'app': 100, 'data': 50, 'cache': 25}
          : null,
    );
    await t.binding.setSurfaceSize(const Size(400, 2400));
    addTearDown(() => t.binding.setSurfaceSize(null));
    await t.runAsync(() async {
      final dir = Directory.systemTemp.createTempSync('nova_an');
      final root = dir.path.replaceAll('\\', '/');
      File('$root/DCIM/a.jpg')
        ..createSync(recursive: true)
        ..writeAsBytesSync(List.filled(10, 1));
      final settings = SettingsController();
      await settings.load();
      final platform = FakeStoragePlatform(root);
      await t.pumpWidget(
        MultiProvider(
          providers: [
            Provider<StoragePlatform>.value(value: platform),
            ChangeNotifierProvider.value(value: settings),
            ChangeNotifierProvider(
              create: (_) => FileBrowserController(platform, settings),
            ),
          ],
          child: const MaterialApp(
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: AnalyzerScreen(),
          ),
        ),
      );
      for (var i = 0; i < 50 && find.text('Apps').evaluate().isEmpty; i++) {
        await Future<void>.delayed(const Duration(milliseconds: 100));
        await t.pump();
      }
      dir.deleteSync(recursive: true);
    });
    expect(find.text('Apps'), findsOneWidget);
    expect(find.text('App cache'), findsOneWidget);
    expect(find.text('System and other'), findsOneWidget);
    expect(find.textContaining('Clean cache'), findsOneWidget);
  });
}
