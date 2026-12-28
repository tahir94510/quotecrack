@Tags(['preview'])
library;

import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:quotecrack/app.dart';
import 'package:quotecrack/models/app_settings.dart';
import 'package:quotecrack/services/storage_service.dart';
import 'package:quotecrack/ui/puzzle_launcher.dart';
import 'package:quotecrack/ui/screens/puzzle_screen.dart';
import 'package:quotecrack/ui/widgets/book_cover.dart';
import 'package:quotecrack/ui/widgets/launch_cover.dart';

import '../fakes/test_harness.dart';
import 'preview_support.dart';

/// Local-only visual walk-through (excluded from CI via the `preview` tag):
/// plays the real app and saves what a player sees to $TOUR_OUT.
/// TOUR_LANG, TOUR_SIZE (WxH@dpr) and TOUR_THEME pick the variant.
final out = Platform.environment['TOUR_OUT'] ?? '/tmp/tour';
final lang = Platform.environment['TOUR_LANG'] ?? 'en';
final theme = Platform.environment['TOUR_THEME'] ?? 'light';
final sizeSpec = Platform.environment['TOUR_SIZE'] ?? '390x844@2';

Future<void> loadFont(String fam, List<String> paths) async {
  final l = FontLoader(fam);
  for (final p in paths) {
    l.addFont(Future.value(ByteData.view(File(p).readAsBytesSync().buffer)));
  }
  await l.load();
}

void main() {
  final catalog = loadRealQuotes();
  final key = GlobalKey();

  setUpAll(() async {
    await loadFont('Inter', [
      'assets/fonts/Inter-Regular.ttf',
      'assets/fonts/Inter-SemiBold.ttf',
      'assets/fonts/Inter-Bold.ttf',
    ]);
    await loadFont('Lora', ['assets/fonts/Lora-Variable.ttf']);
    final root = Platform.environment['FLUTTER_ROOT'] ?? '/opt/fl/flutter';
    final mi =
        '$root/bin/cache/artifacts/material_fonts/MaterialIcons-Regular.otf';
    if (File(mi).existsSync()) await loadFont('MaterialIcons', [mi]);
  });

  Future<void> snap(WidgetTester t, String name) async {
    await t.runAsync(() async {
      final b =
          key.currentContext!.findRenderObject()! as RenderRepaintBoundary;
      final img = await b.toImage(pixelRatio: t.view.devicePixelRatio);
      final data = await img.toByteData(format: ui.ImageByteFormat.png);
      final f = File('$out/$lang-$theme-${sizeSpec.split('@').first}-$name.png')
        ..createSync(recursive: true);
      f.writeAsBytesSync(data!.buffer.asUint8List());
    });
  }

  ui.Image? launchMark;

  Future<Harness> boot(
    WidgetTester t, {
    bool engaged = false,
    bool settle = true,
  }) async {
    final m = RegExp(r'(\d+)x(\d+)@([\d.]+)').firstMatch(sizeSpec)!;
    final dpr = double.parse(m[3]!);
    t.view.devicePixelRatio = dpr;
    t.view.physicalSize = Size(
      double.parse(m[1]!) * dpr,
      double.parse(m[2]!) * dpr,
    );
    addTearDown(t.view.reset);
    final h = await Harness.create(
      quotes: catalog,
      seedJson: engaged
          ? {
              ...seedFor(catalog),
              StorageService.settingsKey: {
                'onboardingDone': true,
                'startingLetters': true,
                'numberClues': true,
                'instantCheck': true,
                'styleNoticeDone': true,
              },
            }
          : null,
    );
    await h.settings.setLanguage(lang);
    await h.settings.setThemeMode(AppThemeMode.values.byName(theme));
    await t.pumpWidget(
      RepaintBoundary(
        key: key,
        child: MultiProvider(
          providers: h.providers,
          child: QuotecrackApp(launchMark: launchMark),
        ),
      ),
    );
    if (!settle) return h;
    await t.pump();
    await t.pump(const Duration(milliseconds: 600));
    return h;
  }

  Future<void> settle(WidgetTester t, [int ms = 900]) async {
    for (var i = 0; i < ms ~/ 100; i++) {
      await t.pump(const Duration(milliseconds: 100));
    }
  }

  testWidgets('launch', (t) async {
    // Frame by frame, from the picture Android leaves behind to the app.
    launchMark = await t.runAsync(
      () async => decodeImageFromList(
        await File('assets/icon/launch_mark.png').readAsBytes(),
      ),
    );
    addTearDown(() => launchMark = null);
    await boot(t, engaged: true, settle: false);
    await snap(t, '00-launch-0');
    await t.pump(const Duration(milliseconds: 600));
    await t.pump();
    for (var i = 1; i <= 3; i++) {
      await t.pump(const Duration(milliseconds: 150));
      await snap(t, '00-launch-$i');
    }
    expect(find.byType(LaunchCover), findsOneWidget);
  });

  testWidgets('first run', (t) async {
    final h = await boot(t);
    await settle(t);
    await snap(t, '01-first-puzzle');
    final s = h.game.session!;
    final open = s.cipherLetters.difference(s.given).toList();
    final first = s.cipherText[h.game.selectedIndex!];
    // A wrong letter first, then the right ones.
    final right = s.cipher.decryptLetter(first);
    final wrong = s.alphabet.letters
        .split('')
        .firstWhere((l) => l != right && !s.lockedLetters.contains(l));
    await t.tap(find.text(wrong).last);
    await settle(t, 500);
    await snap(t, '02-wrong');
    await t.tap(find.text(right).last);
    await settle(t, 500);
    await snap(t, '03-right');
    for (final c in open) {
      if (c == first) continue;
      h.game.selectIndex(s.cipherText.indexOf(c));
      await t.pump();
      await t.tap(find.text(s.cipher.decryptLetter(c)).last);
      await t.pump(const Duration(milliseconds: 200));
    }
    await settle(t, 300);
    await snap(t, '04-solving');
    await settle(t, 2500);
    await snap(t, '05-complete');
    await t.tap(find.byIcon(Icons.arrow_forward));
    await settle(t);
    await snap(t, '06-level2');
    h.game.stopTimer();
  });

  testWidgets('engaged', (t) async {
    final h = await boot(t, engaged: true);
    await settle(t);
    await snap(t, '10-home');
    final context = t.element(find.byType(Scaffold).first);
    PuzzleLauncher.openNextLevel(context);
    await settle(t);
    await snap(t, '11-level');
    await t.tap(find.byKey(const ValueKey('hint-spot')));
    await settle(t, 500);
    await t.tap(find.byKey(const ValueKey('hint-letter')));
    await t.pump(const Duration(milliseconds: 500));
    await t.tap(find.byKey(const ValueKey('hint-spot')));
    await settle(t, 500);
    await snap(t, '12-hint');
    await t.tap(find.byKey(const ValueKey('hint-more')));
    await settle(t);
    await snap(t, '12b-hint-sheet');
    Navigator.of(t.element(find.byType(PuzzleScreen))).pop();
    await settle(t);
    h.game.stopTimer();
    Navigator.of(t.element(find.byType(PuzzleScreen))).pop();
    await settle(t);
    NavigatorState nav() =>
        t.state<NavigatorState>(find.byType(Navigator).first);
    for (final (icon, name) in [
      (Icons.grid_view_rounded, '13-packs'),
      (Icons.insights_outlined, '14-stats'),
      (Icons.emoji_events_outlined, '15-achievements'),
      (Icons.settings_outlined, '16-settings'),
      (Icons.workspace_premium_outlined, '17-premium'),
    ]) {
      // Back to the top first: the list only builds what is near the view.
      await t.drag(find.byType(Scrollable).first, const Offset(0, 2000));
      await settle(t);
      await t.scrollUntilVisible(
        find.byIcon(icon),
        120,
        scrollable: find.byType(Scrollable).first,
      );
      await t.ensureVisible(find.byIcon(icon).first);
      await t.pump();
      await t.tap(find.byIcon(icon).first);
      await settle(t, 1200);
      await snap(t, name);
      if (name == '16-settings') {
        await t.scrollUntilVisible(
          find.byIcon(Icons.info_outline),
          300,
          scrollable: find.byType(Scrollable).first,
        );
        await settle(t);
        await snap(t, '16b-settings-end');
        await t.tap(find.byIcon(Icons.auto_stories_outlined));
        await settle(t);
        await snap(t, '16c-credits');
        nav().pop();
        await settle(t);
      }
      if (name == '13-packs') {
        await t.tap(find.byType(BookCover).first);
        await settle(t);
        await snap(t, '13b-pack');
        nav().pop();
        await settle(t);
      }
      nav().pop();
      await settle(t);
    }
  });
}
