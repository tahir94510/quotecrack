import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:quotecrack/config/app_config.dart';
import 'package:quotecrack/engine/journey.dart';
import 'package:quotecrack/engine/starter_letters.dart';
import 'package:quotecrack/models/pack.dart';
import 'package:quotecrack/models/puzzle.dart';
import 'package:quotecrack/models/quote.dart';
import 'package:quotecrack/services/storage_service.dart';
import 'package:quotecrack/state/game_controller.dart';
import 'package:quotecrack/state/settings_controller.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../fakes/fake_services.dart';
import '../fakes/test_harness.dart';

List<Quote> _allQuotes() => [
  for (final file in Directory(
    'assets/data/quotes',
  ).listSync(recursive: true).whereType<File>())
    if (file.path.endsWith('.json'))
      ...(jsonDecode(file.readAsStringSync()) as List<dynamic>).map(
        (e) => Quote.fromJson(e as Map<String, dynamic>),
      ),
];

Future<GameController> _game([Map<String, Object> prefs = const {}]) async {
  SharedPreferences.setMockInitialValues(prefs);
  return GameController(storage: await StorageService.init());
}

void main() {
  const locales = ['en', 'tr', 'es', 'de', 'fr', 'it', 'pt'];
  final all = _allQuotes();
  List<Quote> free(String l) => [
    for (final q in all)
      if (q.locale == l && !Pack.premiumCategories.contains(q.category)) q,
  ];

  group('starter letters', () {
    test('every level of every language opens fair and solvable', () {
      for (final l in locales) {
        final order = Journey.order(l, free(l));
        for (var level = 1; level <= order.length; level++) {
          final s = PuzzleSession(quote: order[level - 1]);
          s.applyStarterLetters(
            StarterLetters.missingForLevel(level, s.cipherLetters.length),
          );
          final open = s.cipherLetters.length - s.given.length;
          final why = '$l level $level ${order[level - 1].id}';
          expect(open, greaterThanOrEqualTo(1), reason: why);
          expect(s.isSolved, isFalse, reason: why);
          for (final c in s.given) {
            expect(s.isGuessCorrect(c), isTrue, reason: why);
          }
          if (level <= 5) {
            expect(open, lessThanOrEqualTo(5), reason: why);
          }
        }
      }
    });

    test('the same quote always opens the same way', () {
      final q = free('en').first;
      Set<String> open() {
        final s = PuzzleSession(quote: q)..applyStarterLetters(6);
        return s.given;
      }

      expect(open(), open());
    });

    test('challenge levels are every fifth from the configured start', () {
      expect(StarterLetters.isChallengeLevel(10), isFalse);
      expect(StarterLetters.isChallengeLevel(AppConfig.challengeFrom), isTrue);
      expect(
        StarterLetters.isChallengeLevel(AppConfig.challengeFrom + 1),
        isFalse,
      );
    });
  });

  test('the journey holds every free quote exactly once', () {
    for (final l in locales) {
      final pool = free(l);
      final ids = [for (final q in Journey.order(l, pool)) q.id];
      expect(ids.toSet().length, ids.length, reason: l);
      expect(ids.toSet(), containsAll([for (final q in pool) q.id]));
    }
  });

  group('instant check', () {
    test('a right letter locks everywhere, a wrong one waits', () async {
      final game = await _game();
      game.start(shortQuote, daily: false, instantCheck: true);
      final s = game.session!;
      final target = game.selectedCipherLetter!;
      final at = game.selectedIndex;
      final right = s.cipher.decryptLetter(target);
      final wrong = s.alphabet.letters.split('').firstWhere((c) => c != right);

      game.enterGuess(wrong);
      expect(game.lastInputWrong, isTrue);
      expect(game.mistakes, 1);
      expect(game.selectedIndex, at);

      game.enterGuess(right);
      expect(game.lastInputWrong, isFalse);
      expect(s.confirmedLetters, contains(target));
      expect(game.lastLockedPositions.length, greaterThanOrEqualTo(1));
      game.stopTimer();
    });
  });

  group('where should I look?', () {
    test('points at the word with the fewest gaps, then the next', () async {
      final game = await _game();
      game.start(shortQuote, daily: false); // "Less is more."
      final s = game.session!;
      final isStart = s.cipherText.indexOf(' ') + 1;
      // The cursor already rests on LESS; IS needs the fewest letters.
      expect(game.spotNextWord(), 2);
      expect(game.selectedIndex, isStart);
      // Asked again on the same spot: the next best word, LESS.
      expect(game.spotNextWord(), 3);
      expect(game.selectedIndex, 0);
      expect(game.hintsUsed, 0);
      game.stopTimer();
    });
  });

  group('players who update from an older version', () {
    test('keep a half-finished classic board exactly as it was', () async {
      final s = PuzzleSession(quote: shortQuote);
      final letters = s.cipherLetters.toList()..sort();
      final guesses = {letters[0]: 'Q', letters[1]: 'Z'};
      final game = await _game({
        StorageService.puzzleStateKey(shortQuote.id): jsonEncode({
          'guesses': guesses,
          'revealed': <String>[],
          'elapsedSeconds': 42,
          'hintsUsed': 0,
          'solved': false,
        }),
      });
      game.start(
        shortQuote,
        daily: false,
        missingLetters: 3,
        instantCheck: true,
      );
      expect(game.session!.guesses, guesses);
      expect(game.session!.given, isEmpty);
      expect(game.elapsed.inSeconds, 42);
      game.stopTimer();
    });

    test('keep the classic look until they choose the new one', () async {
      SharedPreferences.setMockInitialValues({
        StorageService.settingsKey: jsonEncode({'onboardingDone': true}),
      });
      final old = SettingsController(
        storage: await StorageService.init(),
        notifications: FakeNotificationService(),
      );
      expect(old.settings.startingLetters, isFalse);
      expect(old.settings.numberClues, isFalse);
      expect(old.settings.instantCheck, isFalse);
      expect(old.settings.styleNoticeDone, isFalse);

      SharedPreferences.setMockInitialValues({});
      final fresh = SettingsController(
        storage: await StorageService.init(),
        notifications: FakeNotificationService(),
      );
      expect(fresh.settings.startingLetters, isTrue);
      expect(fresh.settings.numberClues, isTrue);
      expect(fresh.settings.instantCheck, isTrue);
    });
  });
}
