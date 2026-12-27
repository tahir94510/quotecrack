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
import 'package:quotecrack/models/achievement.dart';
import 'package:quotecrack/models/app_settings.dart';
import 'package:quotecrack/models/quote.dart';
import 'package:quotecrack/services/storage_service.dart';
import 'package:quotecrack/ui/puzzle_launcher.dart';
import 'package:quotecrack/ui/screens/packs_screen.dart';
import 'package:quotecrack/ui/screens/stats_screen.dart';
import 'package:quotecrack/ui/theme/app_themes.dart';
import 'package:quotecrack/ui/theme/book_style.dart';

import '../fakes/test_harness.dart';
import 'shots_hires_test.dart' show loadRealQuotes, seedFor;

/// Local-only store-asset generator (excluded from CI via the `preview` tag).
/// Plays the real app, photographs seven moments and binds each one in the
/// cloth of one of the game's own books, with the headline stamped in foil.
///
///   STORE_LANG=en STORE_DEVICE=phone \
///     flutter test test/preview/store_shots_test.dart --tags preview
///
/// Output: `store_assets/screenshots/DEVICE/LANG/0N_name.png`.
final lang = Platform.environment['STORE_LANG'] ?? 'en';
final device = Platform.environment['STORE_DEVICE'] ?? 'phone';
final outRoot = Platform.environment['STORE_OUT'] ?? 'store_assets/screenshots';

/// Canvas in pixels, app window in logical pixels, window width on canvas.
class Spec {
  const Spec(this.canvas, this.app, this.shotWidth, this.headline);
  final Size canvas;
  final Size app;
  final double shotWidth;
  final double headline;
  bool get wide => canvas.width > canvas.height;
}

const specs = {
  'phone': Spec(Size(1080, 1920), Size(390, 748), 756, 80),
  'tablet_7': Spec(Size(1200, 1920), Size(600, 930), 936, 84),
  'tablet_10': Spec(Size(1920, 2560), Size(760, 950), 1480, 128),
  'chromebook': Spec(Size(1920, 1080), Size(1040, 790), 1190, 74),
};

/// name -> cloth. Seven different books, so the set reads as one shelf.
const shots = [
  ('puzzle', 'literature'),
  ('quote', 'inspire'),
  ('books', 'casual'),
  ('home', 'skilled'),
  ('hints', 'wit'),
  ('evening', 'classics'),
  ('streak', 'wisdom'),
];

const headlines = {
  'en': [
    'Every number\nhides a letter',
    'Solve it, and a\nfamous line appears',
    'Eleven books,\nbound in puzzles',
    'A new puzzle\nevery day',
    'Stuck? Help is\nclose at hand',
    'Made for\nquiet evenings',
    'Watch your\nstreak grow',
  ],
  'tr': [
    'Her sayı bir\nharf saklıyor',
    'Çöz, ünlü bir söz\ngün yüzüne çıksın',
    'On bir ciltlik\nbulmaca kitaplığı',
    'Her gün yeni\nbir bulmaca',
    'Takıldığında\nyardım yanında',
    'Sakin\nakşamlar için',
    'Serini her gün\nbiraz daha büyüt',
  ],
  'es': [
    'Cada número\nesconde una letra',
    'Resuélvelo y aparece\nuna frase célebre',
    'Once libros\nllenos de enigmas',
    'Un enigma nuevo\ncada día',
    'Si te atascas,\nla ayuda está cerca',
    'Para las noches\ntranquilas',
    'Haz crecer\ntu racha',
  ],
  'de': [
    'Hinter jeder Zahl\nsteckt ein Buchstabe',
    'Gelöst? Dann erscheint\nein berühmter Satz',
    'Elf Bände\nvoller Rätsel',
    'Jeden Tag\nein neues Rätsel',
    'Festgesteckt?\nHilfe ist nah',
    'Für ruhige\nAbende',
    'Lass deine\nSerie wachsen',
  ],
  'fr': [
    'Chaque nombre\ncache une lettre',
    'Résous-la, et une phrase\ncélèbre apparaît',
    'Onze livres\nremplis d’énigmes',
    'Une nouvelle énigme\nchaque jour',
    'Bloqué ? L’aide\nn’est jamais loin',
    'Pour les soirées\ntranquilles',
    'Fais grandir\nta série',
  ],
  'it': [
    'Ogni numero\nnasconde una lettera',
    'Risolvi, e appare\nuna frase celebre',
    'Undici libri\npieni di enigmi',
    'Un nuovo enigma\nogni giorno',
    'Se ti blocchi,\nl’aiuto è vicino',
    'Per le sere\ntranquille',
    'Fai crescere\nla tua serie',
  ],
  'pt': [
    'Cada número\nesconde uma letra',
    'Resolva, e surge\numa frase célebre',
    'Onze livros\ncheios de enigmas',
    'Um enigma novo\ntodos os dias',
    'Travou? A ajuda\nestá por perto',
    'Para noites\ntranquilas',
    'Faça sua\nsequência crescer',
  ],
};

/// The three real quotations each store page shows: on the bright board, on
/// the finished card and on the evening board.
const picks = {
  'en': ('hum-023', 'hum-018', 'lit-018'),
  'tr': ('tr-l002', 'tr-x2114', 'tr-l003'),
  'es': ('es-n029', 'es-155', 'es-n027'),
  'de': ('de-n001', 'de-c211', 'de-n019'),
  'fr': ('fr-l202', 'fr-101', 'fr-l213'),
  'it': ('it-c001', 'it-x002', 'it-020'),
  'pt': ('pt-151', 'pt-x001', 'pt-n026'),
};

Future<void> loadFont(String fam, List<String> paths) async {
  final l = FontLoader(fam);
  for (final p in paths) {
    l.addFont(Future.value(ByteData.view(File(p).readAsBytesSync().buffer)));
  }
  await l.load();
}

void main() {
  final catalog = loadRealQuotes();
  final spec = specs[device]!;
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

  Quote quote(String id) => catalog.firstWhere((q) => q.id == id);

  Future<ui.Image> photograph(double ratio) async {
    final b = key.currentContext!.findRenderObject()! as RenderRepaintBoundary;
    return b.toImage(pixelRatio: ratio);
  }

  Future<void> settle(WidgetTester t, [int ms = 1200]) async {
    for (var i = 0; i < ms ~/ 100; i++) {
      await t.pump(const Duration(milliseconds: 100));
    }
  }

  Future<Harness> boot(WidgetTester t, AppThemeMode mode) async {
    t.view.devicePixelRatio = 1;
    t.view.physicalSize = spec.app;
    addTearDown(t.view.reset);
    final h = await Harness.create(
      quotes: catalog,
      seedJson: {
        ...seedFor(catalog),
        StorageService.achievementsKey: {
          'ids': [for (final a in Achievement.catalog) a.id],
        },
        StorageService.settingsKey: {
          'onboardingDone': true,
          'startingLetters': true,
          'numberClues': true,
          'instantCheck': true,
          'styleNoticeDone': true,
        },
      },
    );
    h.ads.canRequest.value = false; // store pages show the game, not an ad slot
    await h.settings.setLanguage(lang);
    await h.settings.setThemeMode(mode);
    await t.pumpWidget(
      RepaintBoundary(
        key: key,
        child: MultiProvider(
          providers: h.providers,
          child: const QuotecrackApp(),
        ),
      ),
    );
    await settle(t);
    return h;
  }

  /// Opens [q] and fills in the right letters until [left] are missing.
  Future<void> play(WidgetTester t, Harness h, Quote q, int left) async {
    PuzzleLauncher.open(t.element(find.byType(Scaffold).first), q);
    await settle(t);
    final s = h.game.session!;
    final open = <String>[];
    for (final c in s.cipherText.split('')) {
      if (s.cipherLetters.contains(c) &&
          !s.given.contains(c) &&
          !open.contains(c)) {
        open.add(c);
      }
    }
    for (final c in open.take((open.length - left).clamp(0, open.length))) {
      h.game.selectIndex(s.cipherText.indexOf(c));
      h.game.enterGuess(s.cipher.decryptLetter(c));
      await t.pump(const Duration(seconds: 9));
    }
    await settle(t);
  }

  for (var i = 0; i < shots.length; i++) {
    final (name, cloth) = shots[i];
    testWidgets('$device $lang $name', (t) async {
      final h = await boot(
        t,
        name == 'evening' ? AppThemeMode.dark : AppThemeMode.light,
      );
      final (bright, card, evening) = picks[lang]!;
      final nav = t.state<NavigatorState>(find.byType(Navigator).first);
      switch (name) {
        case 'puzzle':
          await play(t, h, quote(bright), 4);
        case 'evening':
          await play(t, h, quote(evening), 5);
        case 'hints':
          await play(t, h, quote(evening), 6);
          await t.tap(find.byKey(const ValueKey('hint-more')));
          await settle(t);
        case 'quote':
          await play(t, h, quote(card), 0);
          await settle(t, 6000);
        case 'books':
          nav.push(
            MaterialPageRoute<void>(builder: (_) => const PacksScreen()),
          );
          await settle(t);
        case 'streak':
          nav.push(
            MaterialPageRoute<void>(builder: (_) => const StatsScreen()),
          );
          await settle(t);
      }
      h.game.stopTimer();
      final shot = await t.runAsync(
        () => photograph(spec.shotWidth / spec.app.width),
      );

      t.view.physicalSize = spec.canvas;
      await t.pumpWidget(
        RepaintBoundary(
          key: key,
          child: _Plate(
            spec: spec,
            style: BookStyle.forPack(cloth),
            headline: headlines[lang]![i],
            shot: shot!,
          ),
        ),
      );
      await t.pump();
      await t.runAsync(() async {
        final img = await photograph(1);
        final data = await img.toByteData(format: ui.ImageByteFormat.png);
        File('$outRoot/$device/$lang/0${i + 1}_$name.png')
          ..createSync(recursive: true)
          ..writeAsBytesSync(data!.buffer.asUint8List());
      });
    });
  }
}

class _Plate extends StatelessWidget {
  const _Plate({
    required this.spec,
    required this.style,
    required this.headline,
    required this.shot,
  });

  final Spec spec;
  final BookStyle style;
  final String headline;
  final ui.Image shot;

  @override
  Widget build(BuildContext context) {
    final u = spec.canvas.shortestSide / 1080;
    final bezel = 12.0 * u;
    final radius = (spec.wide ? 22.0 : 46.0) * u;
    final window = Container(
      padding: EdgeInsets.all(bezel),
      decoration: BoxDecoration(
        color: const Color(0xFF17181B),
        borderRadius: BorderRadius.circular(radius + bezel),
        border: Border.all(color: style.foil.withValues(alpha: .55), width: 2),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: .45),
            blurRadius: 60 * u,
            offset: Offset(0, 26 * u),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(radius),
        child: RawImage(
          image: shot,
          width: shot.width.toDouble(),
          height: shot.height.toDouble(),
          filterQuality: FilterQuality.high,
        ),
      ),
    );
    final title = Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: spec.wide
          ? CrossAxisAlignment.start
          : CrossAxisAlignment.center,
      children: [
        FittedBox(
          fit: BoxFit.scaleDown,
          child: Text(
            headline,
            textAlign: spec.wide ? TextAlign.left : TextAlign.center,
            style: TextStyle(
              fontFamily: AppThemes.quoteFont,
              fontVariations: const [FontVariation('wght', 600)],
              fontSize: spec.headline,
              height: 1.14,
              color: style.foil,
            ),
          ),
        ),
        SizedBox(height: 26 * u),
        Container(width: 96 * u, height: 3 * u, color: style.foil),
      ],
    );
    return Directionality(
      textDirection: TextDirection.ltr,
      child: ColoredBox(
        color: style.deep,
        child: CustomPaint(
          painter: BookCoverPainter(
            style,
            hinge: false,
            frame: false,
            tile: 120 * u,
            strength: .11,
          ),
          child: spec.wide
              ? Row(
                  children: [
                    Expanded(
                      child: Padding(
                        padding: EdgeInsets.fromLTRB(84 * u, 0, 40 * u, 0),
                        child: Align(
                          alignment: Alignment.centerLeft,
                          child: title,
                        ),
                      ),
                    ),
                    window,
                    SizedBox(width: 60 * u),
                  ],
                )
              : Column(
                  children: [
                    Expanded(
                      child: Padding(
                        padding: EdgeInsets.symmetric(horizontal: 60 * u),
                        child: Center(child: title),
                      ),
                    ),
                    window,
                    SizedBox(height: 70 * u),
                  ],
                ),
        ),
      ),
    );
  }
}
