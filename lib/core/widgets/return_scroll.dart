import 'package:flutter/widgets.dart';

/// Keeps a folder list where the user left it when going back up, the
/// way Windows Explorer does: the scroll position of the parent folder is
/// restored, and if the folder just left is still off screen (another
/// sort order, opened from elsewhere) it is brought to the middle.
///
/// Bringing it to the middle needs equally tall rows (`prototypeItem` / a
/// grid with a fixed aspect ratio) — row height is derived from the
/// content height. Pass `uniform: false` for other lists; they get the
/// exact old position only.
class ReturnScroll {
  ScrollController _controller = ScrollController(keepScrollOffset: false);
  String? _key;
  final Map<String, double> _offsets = {};

  /// Controller for the list showing [folder] in [layout] ("list",
  /// "small"…). A new one is made when either changes. [focusIndex] is
  /// the row of the folder the user just came out of, or null / -1.
  ScrollController controllerFor(
    String folder, {
    String layout = '',
    int? focusIndex,
    required int count,
    int columns = 1,
    double padding = 0,
    bool uniform = true,
  }) {
    final key = '$layout|$folder';
    if (key == _key) return _controller;
    final old = _controller;
    final returning = focusIndex != null && focusIndex >= 0;
    _key = key;
    final c = _controller = ScrollController(
      keepScrollOffset: false,
      initialScrollOffset: returning ? _offsets[folder] ?? 0 : 0,
    );
    if (!returning) _offsets.remove(folder);
    c.addListener(() {
      if (c.hasClients) _offsets[folder] = c.offset;
    });
    WidgetsBinding.instance.addPostFrameCallback((_) {
      old.dispose();
      if (returning && uniform && c == _controller && c.hasClients) {
        _reveal(c.position, focusIndex ~/ columns, count, columns, padding);
      }
    });
    return c;
  }

  static void _reveal(
    ScrollPosition p,
    int row,
    int count,
    int columns,
    double padding,
  ) {
    final rows = (count / columns).ceil();
    if (rows == 0 || p.maxScrollExtent <= 0) return;
    final content = p.maxScrollExtent + p.viewportDimension - 2 * padding;
    final height = content / rows;
    final top = padding + row * height;
    final visible =
        top >= p.pixels && top + height <= p.pixels + p.viewportDimension;
    if (visible) return;
    p.jumpTo(
      (top - (p.viewportDimension - height) / 2).clamp(0.0, p.maxScrollExtent),
    );
  }

  void dispose() => _controller.dispose();
}
