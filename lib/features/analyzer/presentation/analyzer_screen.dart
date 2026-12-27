import 'dart:isolate';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/models/storage_volume.dart';
import '../../../core/platform/storage_platform.dart';
import '../../../core/settings/settings_controller.dart';
import '../../../core/utils/format.dart';
import '../../../core/utils/l10n_ext.dart';
import '../../apps/data/apps_service.dart';
import '../../apps/presentation/apps_screen.dart';
import '../../apps/presentation/cleaner_screen.dart';
import '../../categories/presentation/categories_screen.dart';
import '../../file_manager/application/file_browser_controller.dart';

/// "What takes up space": used storage split into apps, app data, app
/// cache, every file category and the rest (system), plus the largest
/// folders. Rows open the screen where that part can be cleaned.
class AnalyzerScreen extends StatefulWidget {
  const AnalyzerScreen({super.key, this.onOpenFolder});

  /// Opens a folder in the Files tab.
  final void Function(String path)? onOpenFolder;

  @override
  State<AnalyzerScreen> createState() => _AnalyzerScreenState();
}

class _Part {
  const _Part(this.label, this.bytes, this.color, this.icon, this.open);
  final String label;
  final int bytes;
  final Color color;
  final IconData icon;

  /// Screen for this part; null when there is nothing to open.
  final Widget Function()? open;
}

class _AnalyzerScreenState extends State<AnalyzerScreen>
    with WidgetsBindingObserver {
  StorageStats? _stats;
  AppTotals? _apps;
  Map<String, List<ScanFile>>? _files;
  List<(String, int)> _folders = [];
  bool _busy = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    WidgetsBinding.instance.addPostFrameCallback((_) => _scan());
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    // Back from the "Usage access" settings page.
    if (state == AppLifecycleState.resumed && _apps == null) _scan();
  }

  Future<void> _scan() async {
    if (_busy || !mounted) return;
    setState(() => _busy = true);
    final platform = context.read<StoragePlatform>();
    try {
      await context.read<FileBrowserController>().ensureInitialized();
      if (!mounted) return;
      final root = primaryRoot(context);
      final (stats, apps, scan) = await (
        platform.getStats(root),
        AppsService.totals(),
        scanStorage(root),
      ).wait;
      if (!mounted) return;
      setState(() {
        _stats = stats;
        _apps = apps;
        _files = scan.$1;
        _folders = scan.$2;
      });
    } catch (e) {
      // Keep whatever was measured before; the refresh button retries.
      debugPrint('storage scan failed: $e');
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _open(Widget Function() page) async {
    await Navigator.of(context)
        .push(MaterialPageRoute<void>(builder: (_) => page()));
    await _scan();
  }

  @override
  Widget build(BuildContext context) {
    final tr = l10n(context);
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final unit = context.watch<SettingsController>().sizeUnit;
    final stats = _stats;
    final files = _files;
    final apps = _apps;

    Widget body;
    if (stats == null || files == null) {
      body = Center(
        child: _busy
            ? Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const CircularProgressIndicator(),
                  const SizedBox(height: 12),
                  Text(tr.scanning),
                ],
              )
            : OutlinedButton(onPressed: _scan, child: Text(tr.rescan)),
      );
    } else {
      final parts = <_Part>[
        if (apps != null) ...[
          _Part(
            tr.partApps,
            apps.appBytes,
            Colors.indigo,
            Icons.apps,
            () => const AppsScreen(),
          ),
          _Part(
            tr.partAppData,
            apps.dataBytes,
            Colors.cyan.shade700,
            Icons.data_usage,
            () => const AppsScreen(),
          ),
          _Part(
            tr.partCache,
            apps.cacheBytes,
            Colors.amber.shade700,
            Icons.cached,
            () => const CleanerScreen(),
          ),
        ],
        for (final c in categoryIds)
          // "Large" repeats files already counted in other categories.
          if (c != 'large')
            _Part(
              catLabel(tr, c),
              files[c]!.fold<int>(0, (s, f) => s + f.$2),
              catColor(c),
              catIcon(c),
              () => CategoryFilesScreen(category: c, files: [...files[c]!]),
            ),
      ]..sort((a, b) => b.bytes.compareTo(a.bytes));
      final known = parts.fold<int>(0, (s, p) => s + p.bytes);
      final rest = stats.usedBytes - known;
      if (rest > 0) {
        parts.add(
          _Part(
            apps == null ? tr.partRestWithApps : tr.partSystem,
            rest,
            scheme.outline,
            Icons.settings_suggest_outlined,
            null,
          ),
        );
      }
      final total = stats.totalBytes == 0 ? 1 : stats.totalBytes;
      final largest = _folders.isEmpty ? 1 : _folders.first.$2;

      body = ListView(
        padding: const EdgeInsets.only(bottom: 24),
        children: [
          Card(
            margin: const EdgeInsets.all(12),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    tr.usedOf(
                      formatBytes(stats.usedBytes, unit),
                      formatBytes(stats.totalBytes, unit),
                    ),
                    style: theme.textTheme.titleLarge,
                  ),
                  Text(
                    tr.freeOf(
                      formatBytes(stats.freeBytes, unit),
                      formatBytes(stats.totalBytes, unit),
                    ),
                    style: theme.textTheme.bodySmall,
                  ),
                  const SizedBox(height: 14),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: SizedBox(
                      height: 18,
                      child: Row(
                        children: [
                          for (final p in parts)
                            if (p.bytes * 1000 ~/ total > 0)
                              Expanded(
                                flex: p.bytes * 1000 ~/ total,
                                child: ColoredBox(
                                  color: p.color,
                                  child: const SizedBox.expand(),
                                ),
                              ),
                          if (stats.freeBytes * 1000 ~/ total > 0)
                            Expanded(
                              flex: stats.freeBytes * 1000 ~/ total,
                              child: ColoredBox(
                                color: scheme.surfaceContainerHighest,
                                child: const SizedBox.expand(),
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          if (apps == null)
            Card(
              margin: const EdgeInsets.fromLTRB(12, 0, 12, 8),
              color: scheme.secondaryContainer,
              child: ListTile(
                leading: const Icon(Icons.query_stats),
                title: Text(tr.usageAccessTitle),
                subtitle: Text(tr.usageAccessNote),
                trailing: FilledButton.tonal(
                  onPressed: AppsService.openUsageAccess,
                  child: Text(tr.allow),
                ),
              ),
            )
          else
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 0, 12, 8),
              child: FilledButton.icon(
                icon: const Icon(Icons.cleaning_services_outlined),
                label: Text(tr.cleanCache(formatBytes(apps.cacheBytes, unit))),
                onPressed: () => _open(() => const CleanerScreen()),
              ),
            ),
          for (final p in parts)
            ListTile(
              leading: CircleAvatar(
                backgroundColor: p.color.withValues(alpha: 0.18),
                child: Icon(p.icon, color: p.color),
              ),
              title: Text(p.label),
              subtitle: Text('${(p.bytes * 100 / total).toStringAsFixed(1)} %'),
              trailing: Text(
                formatBytes(p.bytes, unit),
                style: theme.textTheme.titleSmall,
              ),
              onTap: p.open == null ? null : () => _open(p.open!),
            ),
          if (_folders.isNotEmpty) ...[
            const Divider(height: 28),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 4),
              child: Text(tr.largestFolders, style: theme.textTheme.titleSmall),
            ),
            for (final f in _folders)
              ListTile(
                leading: Icon(Icons.folder, color: scheme.primary),
                title: Text(f.$1.substring(f.$1.lastIndexOf('/') + 1)),
                subtitle: Padding(
                  padding: const EdgeInsets.only(top: 6),
                  child: LinearProgressIndicator(value: f.$2 / largest),
                ),
                trailing: Text(formatBytes(f.$2, unit)),
                onTap: widget.onOpenFolder == null
                    ? null
                    : () {
                        Navigator.of(context).pop();
                        widget.onOpenFolder!(f.$1);
                      },
              ),
          ],
        ],
      );
    }
    return Scaffold(
      appBar: AppBar(
        title: Text(tr.analyzer),
        actions: [
          IconButton(
            tooltip: tr.rescan,
            icon: const Icon(Icons.refresh),
            onPressed: _busy ? null : _scan,
          ),
        ],
        bottom: _busy && stats != null
            ? const PreferredSize(
                preferredSize: Size.fromHeight(4),
                child: LinearProgressIndicator(),
              )
            : null,
      ),
      body: body,
    );
  }
}

/// Category scan + largest folders in a worker isolate. Top-level on
/// purpose: a closure made inside the State would drag the whole screen
/// along, which can't be sent to an isolate.
Future<(Map<String, List<ScanFile>>, List<(String, int)>)> scanStorage(
  String root,
) => Isolate.run(() {
  final files = scanCategories(root);
  return (files, topFolders(root, files));
});

/// The ten largest top-level folders of [root] by scanned file size.
List<(String, int)> topFolders(String root, Map<String, List<ScanFile>> files) {
  final sums = <String, int>{};
  for (final e in files.entries) {
    if (e.key == 'large') continue;
    for (final f in e.value) {
      final end = f.$1.indexOf('/', root.length + 1);
      if (end < 0) continue; // file directly in the root
      sums.update(
        f.$1.substring(0, end),
        (v) => v + f.$2,
        ifAbsent: () => f.$2,
      );
    }
  }
  final list = [for (final e in sums.entries) (e.key, e.value)]
    ..sort((a, b) => b.$2.compareTo(a.$2));
  return list.take(10).where((e) => e.$2 > 0).toList();
}
