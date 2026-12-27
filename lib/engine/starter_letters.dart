/// Starter letters: which letters of a puzzle are already filled in when the
/// board opens.
///
/// A completely blank cryptogram is the hardest possible opening, and it is
/// what a brand-new player used to meet first. Opening with some letters in
/// place turns "stare at noise" into "finish the word" while keeping the
/// deduction. How many letters stay missing is decided here (per level, pack
/// difficulty or daily); WHICH ones is a pure, deterministic function of the
/// quote, so everyone who plays the same daily gets the same starting board.
library;

import '../config/app_config.dart';
import 'cipher.dart';
import 'deterministic_rng.dart';
import 'difficulty.dart';

abstract final class StarterLetters {
  /// Distinct letters left for the player on journey level [level] (1-based) of
  /// a quote with [unique] distinct letters.
  ///
  /// The first five levels are fixed, tiny steps; after that the missing share
  /// climbs slowly to [AppConfig.journeyMaxMissing]. Every fifth level from
  /// [AppConfig.challengeFrom] on asks for noticeably more.
  static int missingForLevel(int level, int unique) {
    const opening = [3, 3, 4, 4, 5];
    if (level <= opening.length) {
      return _clampMissing(opening[level < 1 ? 0 : level - 1], unique);
    }
    // A third of the letters at level 6, then +0.8 points a level, capped.
    var share = 0.33 + (level - 6) * 0.008;
    if (share > AppConfig.journeyMaxMissing) {
      share = AppConfig.journeyMaxMissing;
    }
    if (isChallengeLevel(level)) share += 0.12;
    return _clampMissing((unique * share).round(), unique, floor: 5);
  }

  /// Every fifth level is a tougher one, once the player has found their feet.
  static bool isChallengeLevel(int level) =>
      level >= AppConfig.challengeFrom && level % 5 == 0;

  /// Distinct letters left for the player when a quote of [difficulty] is
  /// opened from a pack, or null for a classic blank board (Expert).
  static int? missingForDifficulty(Difficulty difficulty, int unique) {
    final given = AppConfig.packGivenShare[difficulty.name] ?? 0;
    if (given <= 0) return null;
    return _clampMissing((unique * (1 - given)).round(), unique, floor: 5);
  }

  /// The daily is one shared puzzle for beginners and veterans alike, so even
  /// an Expert-grade quote opens with a few footholds.
  static int missingForDaily(Difficulty difficulty, int unique) {
    var given = AppConfig.packGivenShare[difficulty.name] ?? 0;
    if (given < AppConfig.dailyMinGivenShare) {
      given = AppConfig.dailyMinGivenShare;
    }
    return _clampMissing((unique * (1 - given)).round(), unique, floor: 5);
  }

  static int _clampMissing(int missing, int unique, {int floor = 1}) {
    if (unique <= 1) return unique;
    final lo = floor > unique ? unique : floor;
    if (missing < lo) return lo;
    return missing > unique ? unique : missing;
  }

  /// The plain letters to fill in up front so that exactly [missing] distinct
  /// letters of [words] (already reduced to alphabet letters) are left.
  ///
  /// Chooses the MISSING letters greedily: each step hides the letter that
  /// spreads the gaps most evenly over the words (no word should start empty
  /// while another is complete) and prefers letters that occur more than once,
  /// because one good guess filling several cells is the fun part. Ties are
  /// broken by a hash of [seed], never by map order.
  static Set<String> pick({
    required List<String> words,
    required int missing,
    required String seed,
  }) {
    final counts = <String, int>{};
    for (final w in words) {
      for (final ch in w.split('')) {
        counts[ch] = (counts[ch] ?? 0) + 1;
      }
    }
    final unique = counts.keys.toList()..sort();
    if (missing >= unique.length) return const {};
    if (missing <= 0) return unique.toSet();

    final jitter = {
      for (final ch in unique)
        ch: (stableStringHash('$seed|$ch') % 1000) / 1000.0,
    };
    final hidden = <String>{};
    while (hidden.length < missing) {
      String? best;
      var bestScore = double.negativeInfinity;
      for (final ch in unique) {
        if (hidden.contains(ch)) continue;
        final score = _score(words, hidden, ch, counts[ch]!) + jitter[ch]! * .6;
        if (score > bestScore) {
          bestScore = score;
          best = ch;
        }
      }
      hidden.add(best!);
    }
    return unique.toSet().difference(hidden);
  }

  static double _score(
    List<String> words,
    Set<String> hidden,
    String candidate,
    int count,
  ) {
    // Fill several cells with one guess: good, with diminishing returns.
    var score = (count > 3 ? 3 : count) * 0.30;
    for (final w in words) {
      if (!w.contains(candidate)) continue;
      var before = 0;
      var after = 0;
      for (final ch in w.split('')) {
        final wasHidden = hidden.contains(ch);
        if (wasHidden) before++;
        if (wasHidden || ch == candidate) after++;
      }
      final f0 = before / w.length;
      final f1 = after / w.length;
      // Squared share: the second gap in a word costs more than the first gap
      // in an untouched one, so gaps spread out.
      score -= (f1 * f1 - f0 * f0) * 2.2;
      // A word of three or more letters with nothing in it gives no foothold.
      if (after == w.length && w.length >= 3) score -= 2.0;
    }
    return score;
  }

  /// Convenience for the game layer: the CIPHER letters to pre-fill.
  static Set<String> pickCipher({
    required CipherMap cipher,
    required List<String> words,
    required int missing,
    required String seed,
  }) => {
    for (final p in pick(words: words, missing: missing, seed: seed))
      cipher.encryptLetter(p),
  };
}
