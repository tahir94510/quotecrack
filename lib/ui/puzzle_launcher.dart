import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../engine/journey.dart';
import '../engine/quote_repository.dart';
import '../engine/starter_letters.dart';
import '../models/quote.dart';
import '../state/game_controller.dart';
import '../state/progress_controller.dart';
import '../state/settings_controller.dart';
import 'screens/puzzle_screen.dart';

/// The one place that decides HOW a puzzle opens (starter letters, instant
/// checking) and puts the solving screen on top. Every entry point goes through
/// it, so a quote plays the same whether it was reached from Home, a pack or
/// the finish screen.
abstract final class PuzzleLauncher {
  /// The next journey puzzle in [locale]: the first level quote that is not
  /// solved yet, or null when every one of them is.
  static Quote? nextLevelQuote(
    QuoteRepository repo,
    ProgressController progress,
    String locale,
  ) {
    // The tutorial is for the first step only: someone who already solved
    // other puzzles (an older version had no levels) starts right after it.
    final newcomer = progress.levelFor(locale) == 1;
    final tutorial = Journey.tutorialQuoteFor(locale).id;
    for (final q in repo.journeyFor(locale)) {
      if (!newcomer && q.id == tutorial) continue;
      if (!progress.isSolved(q.id)) return q;
    }
    return null;
  }

  /// How many distinct letters [quote] opens without, or null for a classic
  /// blank board. The single source for both the real start and the preview on
  /// Home.
  static int? missingFor(
    Quote quote, {
    required bool startingLetters,
    bool daily = false,
    int? level,
  }) {
    final unique = quote.usedLetters.length;
    // The very first puzzle is a lesson: it opens this way for everyone.
    if (level == 1) return StarterLetters.missingForLevel(1, unique);
    if (!startingLetters) return null;
    if (level != null) return StarterLetters.missingForLevel(level, unique);
    if (daily) {
      return StarterLetters.missingForDaily(quote.difficulty, unique);
    }
    return StarterLetters.missingForDifficulty(quote.difficulty, unique);
  }

  /// Loads [quote] into the [GameController] without navigating.
  static void start(
    BuildContext context,
    Quote quote, {
    bool daily = false,
    DateTime? day,
    String? packId,
    int? level,
  }) {
    final settings = context.read<SettingsController>().settings;
    context.read<GameController>().start(
      quote,
      daily: daily,
      day: day,
      packId: packId,
      level: level,
      alreadySolved: context.read<ProgressController>().isSolved(quote.id),
      missingLetters: missingFor(
        quote,
        startingLetters: settings.startingLetters,
        daily: daily,
        level: level,
      ),
      instantCheck: settings.instantCheck,
    );
  }

  /// Starts [quote] and opens the solving screen, on top of the current one or
  /// in its place ([replace], used by the finish screen).
  static void open(
    BuildContext context,
    Quote quote, {
    bool daily = false,
    DateTime? day,
    String? packId,
    int? level,
    bool replace = false,
  }) {
    start(context, quote, daily: daily, day: day, packId: packId, level: level);
    final route = MaterialPageRoute<void>(builder: (_) => const PuzzleScreen());
    final navigator = Navigator.of(context);
    if (replace) {
      navigator.pushReplacement(route);
    } else {
      navigator.push(route);
    }
  }

  /// Opens the player's current journey level. Returns false when there is no
  /// unsolved level left.
  static bool openNextLevel(BuildContext context, {bool replace = false}) {
    final locale = Localizations.localeOf(context).languageCode;
    final progress = context.read<ProgressController>();
    final next = nextLevelQuote(
      context.read<QuoteRepository>(),
      progress,
      locale,
    );
    if (next == null) return false;
    open(context, next, level: progress.levelFor(locale), replace: replace);
    return true;
  }

  /// The very first puzzle again, with its coaching. Solving it a second time
  /// changes no progress.
  static void openTutorial(BuildContext context) {
    final locale = Localizations.localeOf(context).languageCode;
    open(context, Journey.tutorialQuoteFor(locale), level: 1);
  }
}
