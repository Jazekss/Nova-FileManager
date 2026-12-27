import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nova_file_manager/core/widgets/return_scroll.dart';
import 'package:nova_file_manager/features/analyzer/presentation/analyzer_screen.dart';

void main() {
  late ReturnScroll scroll;

  Widget list(String folder, {int? focus, int count = 200}) => MaterialApp(
    home: ListView.builder(
      key: ValueKey(folder),
      controller: scroll.controllerFor(folder, focusIndex: focus, count: count),
      itemExtent: 50,
      itemCount: count,
      itemBuilder: (_, i) => Text('$folder $i'),
    ),
  );

  ScrollPosition pos(WidgetTester t) =>
      t.state<ScrollableState>(find.byType(Scrollable).first).position;

  setUp(() => scroll = ReturnScroll());

  testWidgets('going back restores the old position', (t) async {
    await t.pumpWidget(list('/a'));
    pos(t).jumpTo(3000);
    await t.pumpWidget(list('/a/x'));
    expect(pos(t).pixels, 0);
    await t.pumpWidget(list('/a', focus: 62));
    await t.pump();
    expect(pos(t).pixels, 3000);
    // Entering the folder afresh starts at the top.
    await t.pumpWidget(list('/b'));
    await t.pumpWidget(list('/a'));
    expect(pos(t).pixels, 0);
  });

  testWidgets('an off-screen folder is centred', (t) async {
    await t.pumpWidget(list('/a/x'));
    await t.pumpWidget(list('/a', focus: 100));
    await t.pump();
    final p = pos(t);
    expect(p.pixels + p.viewportDimension / 2, closeTo(100 * 50 + 25, 1));
    // Near the end it is clamped, not overscrolled.
    await t.pumpWidget(list('/c', focus: 199));
    await t.pump();
    expect(pos(t).pixels, pos(t).maxScrollExtent);
    expect(find.text('/c 199'), findsOneWidget);
  });

  test('topFolders sums per top-level folder and skips "large"', () {
    final r = topFolders('/s', {
      'images': [('/s/DCIM/a/1.jpg', 10, 0), ('/s/DCIM/2.jpg', 5, 0)],
      'videos': [('/s/Movies/x.mp4', 40, 0)],
      'large': [('/s/Movies/x.mp4', 40, 0)],
      'other': [('/s/root.bin', 99, 0)],
    });
    expect(r, [('/s/Movies', 40), ('/s/DCIM', 15)]);
  });
}
