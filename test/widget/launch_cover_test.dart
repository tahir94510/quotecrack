import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:quotecrack/ui/widgets/launch_cover.dart';

Future<ui.Image> _mark(WidgetTester tester) async => (await tester.runAsync(
  () async => decodeImageFromList(
    await File('assets/icon/launch_mark.png').readAsBytes(),
  ),
))!;

void main() {
  testWidgets('covers the first frame, lifts, and leaves the app untouched', (
    tester,
  ) async {
    var built = 0;
    await tester.pumpWidget(
      LaunchCover(
        mark: await _mark(tester),
        child: _Counter(onInit: () => built++),
      ),
    );
    expect(find.byType(RawImage), findsOneWidget);
    await tester.pump(const Duration(milliseconds: 600));
    await tester.pumpAndSettle();
    expect(find.byType(RawImage), findsNothing);
    expect(built, 1, reason: 'the app must not restart when the cover goes');
  });

  testWidgets('the cover never swallows a touch', (tester) async {
    var taps = 0;
    await tester.pumpWidget(
      Directionality(
        textDirection: TextDirection.ltr,
        child: LaunchCover(
          mark: await _mark(tester),
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () => taps++,
          ),
        ),
      ),
    );
    await tester.tapAt(const Offset(200, 200));
    expect(taps, 1);
    await tester.pump(const Duration(milliseconds: 600));
    await tester.pumpAndSettle();
  });

  testWidgets('no picture, no cover', (tester) async {
    await tester.pumpWidget(const LaunchCover(mark: null, child: SizedBox()));
    expect(find.byType(RawImage), findsNothing);
  });

  test('Android draws the same cover, in light and in dark', () {
    const res = 'android/app/src/main/res';
    final colors = File('$res/values/colors.xml').readAsStringSync();
    final hex = LaunchCover.cloth
        .toARGB32()
        .toRadixString(16)
        .substring(2)
        .toUpperCase();
    expect(colors, contains('<color name="splash_background">#$hex</color>'));
    expect(
      Directory(res).listSync().where((e) => e.path.contains('night')),
      isEmpty,
      reason: 'a night variant would disagree with the theme set in the game',
    );
  });
}

class _Counter extends StatefulWidget {
  const _Counter({required this.onInit});

  final VoidCallback onInit;

  @override
  State<_Counter> createState() => _CounterState();
}

class _CounterState extends State<_Counter> {
  @override
  void initState() {
    super.initState();
    widget.onInit();
  }

  @override
  Widget build(BuildContext context) => const SizedBox.expand();
}
