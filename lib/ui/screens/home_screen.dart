import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../../config/app_config.dart';
import '../../engine/daily_puzzle.dart';
import '../../engine/quote_repository.dart';
import '../../engine/starter_letters.dart';
import '../../l10n/app_localizations.dart';
import '../../models/puzzle.dart';
import '../../models/quote.dart';
import '../../services/haptics_service.dart';
import '../../services/music_service.dart';
import '../../state/economy_controller.dart';
import '../../state/game_controller.dart';
import '../../state/progress_controller.dart';
import '../../state/settings_controller.dart';
import '../puzzle_launcher.dart';
import '../theme/app_themes.dart';
import '../theme/book_style.dart';
import '../theme/palette.dart';
import '../widgets/banner_ad_slot.dart';
import '../widgets/brand_mark.dart';
import '../widgets/chapter_strip.dart';
import '../widgets/hero_colors.dart';
import '../widgets/page_body.dart';
import '../widgets/pressable_scale.dart';
import '../widgets/scale_safe.dart';
import '../widgets/streak_badge.dart';
import 'achievements_screen.dart';
import 'packs_screen.dart';
import 'paywall_screen.dart';
import 'settings_screen.dart';
import 'stats_screen.dart';

/// Home answers one question first: what do I play now? The big card is always
/// the next level, today's puzzle sits right under it, and everything else
/// (packs, statistics, achievements, premium) is a quiet row below.
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // Double-back-to-exit guard: the first back press on the root screen shows a
  // hint and arms a ~2s window; a second press inside it actually leaves the
  // app, so a stray tap never drops the player out mid-session.
  DateTime? _lastBackPress;

  void _handleBack(BuildContext context) {
    final now = DateTime.now();
    final last = _lastBackPress;
    if (last != null && now.difference(last) < const Duration(seconds: 2)) {
      SystemNavigator.pop();
      return;
    }
    _lastBackPress = now;
    final l10n = AppLocalizations.of(context);
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(l10n.pressBackAgainToExit),
          duration: const Duration(seconds: 2),
          behavior: SnackBarBehavior.floating,
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    final repo = context.read<QuoteRepository>();
    final progress = context.watch<ProgressController>();
    final economy = context.watch<EconomyController>();
    // Listen to ONLY what Home shows, so an unrelated settings change never
    // rebuilds the whole screen.
    final startingLetters = context.select<SettingsController, bool>(
      (s) => s.settings.startingLetters,
    );
    final showStyleNotice = context.select<SettingsController, bool>(
      (s) => !s.settings.styleNoticeDone,
    );
    final l10n = AppLocalizations.of(context);

    // Content follows the player's language: each language has its own levels,
    // daily and packs.
    final locale = Localizations.localeOf(context).languageCode;
    final localeQuotes = repo.forLocale(locale);
    final solvedHere = localeQuotes
        .where((q) => progress.isSolved(q.id))
        .length;
    final levelQuote = PuzzleLauncher.nextLevelQuote(repo, progress, locale);
    final level = progress.levelFor(locale);
    final settled =
        progress.aggregate.totalSolved >= AppConfig.homeBannerMinSolves;

    return PopScope(
      // Never let the framework pop the root route directly; route the back
      // gesture through the double-press guard instead.
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (didPop) return;
        _handleBack(context);
      },
      child: Scaffold(
        body: SafeArea(
          child: Column(
            children: [
              Expanded(
                child: PageBody(
                  child: ScaleSafe(
                    child: ListView(
                      padding: const EdgeInsets.fromLTRB(20, 12, 20, 16),
                      children: [
                        _Header(streak: progress.displayStreakFor(locale)),
                        const SizedBox(height: 14),
                        if (showStyleNotice) ...[
                          const _StyleNoticeCard(),
                          const SizedBox(height: 12),
                        ],
                        _LevelCard(
                          level: level,
                          quote: levelQuote,
                          startingLetters: startingLetters,
                        ),
                        const SizedBox(height: 12),
                        _DailyCard(locale: locale),
                        _ContinuePackCard(levelQuoteId: levelQuote?.id),
                        const SizedBox(height: 12),
                        IntrinsicHeight(
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              _SmallTile(
                                icon: Icons.grid_view_rounded,
                                title: l10n.puzzlePacks,
                                value: '$solvedHere/${localeQuotes.length}',
                                builder: (_) => const PacksScreen(),
                              ),
                              const SizedBox(width: 10),
                              _SmallTile(
                                icon: Icons.insights_outlined,
                                title: l10n.statistics,
                                value:
                                    '${progress.statsFor(locale).totalSolved}',
                                builder: (_) => const StatsScreen(),
                              ),
                              const SizedBox(width: 10),
                              _SmallTile(
                                icon: Icons.emoji_events_outlined,
                                title: l10n.achievements,
                                value:
                                    '${progress.unlockedAchievementIds.length}',
                                builder: (_) => const AchievementsScreen(),
                              ),
                            ],
                          ),
                        ),
                        // Nobody buys a game they have not played yet: the
                        // offer appears once the first few puzzles are solved.
                        if (!economy.premium && settled) ...[
                          const SizedBox(height: 12),
                          const _PremiumRow(),
                        ],
                      ],
                    ),
                  ),
                ),
              ),
              if (settled) const BannerAdSlot(slotName: 'home'),
            ],
          ),
        ),
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header({required this.streak});

  final int streak;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final settingsCtl = context.read<SettingsController>();
    // Listen to ONLY the music flag so toggling it repaints just the icon.
    final musicOn = context.select<SettingsController, bool>(
      (s) => s.settings.music,
    );
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        // Scales down rather than pushing the controls off a narrow phone when
        // large system text is on.
        const Flexible(
          child: FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: BrandWordmark(fontSize: 26),
          ),
        ),
        MediaQuery.withClampedTextScaling(
          maxScaleFactor: 1.1,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              // One-tap music mute, mirrored by Settings.
              IconButton(
                tooltip: l10n.musicToggleTooltip,
                visualDensity: VisualDensity.compact,
                onPressed: () {
                  context.read<HapticsService>().tap();
                  settingsCtl.setMusicAndApply(
                    !musicOn,
                    context.read<MusicService>(),
                  );
                },
                icon: Icon(
                  musicOn
                      ? Icons.music_note_outlined
                      : Icons.music_off_outlined,
                ),
              ),
              // Only a live streak is worth showing; "0" just adds clutter.
              if (streak >= 1) ...[
                const SizedBox(width: 4),
                StreakBadge(streak: streak),
                const SizedBox(width: 4),
              ],
              IconButton(
                tooltip: l10n.settingsTooltip,
                visualDensity: VisualDensity.compact,
                onPressed: () => Navigator.of(context).push(
                  MaterialPageRoute(builder: (_) => const SettingsScreen()),
                ),
                icon: const Icon(Icons.settings_outlined),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

/// The next level: chapter, number, a glimpse of the actual board and one big
/// button.
class _LevelCard extends StatelessWidget {
  const _LevelCard({
    required this.level,
    required this.quote,
    required this.startingLetters,
  });

  final int level;
  final Quote? quote;
  final bool startingLetters;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    // Every chapter has its own binding, so finishing one opens a new volume.
    final binding = BookStyle.forChapter(ChapterStrip.chapterOf(level));
    final q = quote;
    final challenge = StarterLetters.isChallengeLevel(level);

    void play() {
      context.read<HapticsService>().tap();
      PuzzleLauncher.openNextLevel(context);
    }

    return PressableScale(
      child: Material(
        borderRadius: BorderRadius.circular(22),
        clipBehavior: Clip.antiAlias,
        color: binding.cloth,
        child: InkWell(
          onTap: q == null ? null : play,
          child: CustomPaint(
            painter: BookCoverPainter(
              binding,
              hinge: false,
              frame: false,
              tile: 58,
              strength: .13,
            ),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 18, 20, 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          l10n.chapterLabel(ChapterStrip.chapterOf(level)),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 1.4,
                            color: HeroColors.gold,
                          ),
                        ),
                      ),
                      if (challenge && q != null)
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(
                              Icons.whatshot_outlined,
                              size: 16,
                              color: HeroColors.gold,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              l10n.challengeLevel,
                              style: const TextStyle(
                                fontSize: 12.5,
                                fontWeight: FontWeight.w600,
                                color: HeroColors.ink,
                              ),
                            ),
                          ],
                        ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    l10n.levelTitle(level),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontFamily: AppThemes.quoteFont,
                      fontVariations: [FontVariation('wght', 600)],
                      fontSize: 34,
                      height: 1.15,
                      color: HeroColors.ink,
                    ),
                  ),
                  const SizedBox(height: 14),
                  if (q == null)
                    Text(
                      l10n.journeyDone,
                      style: const TextStyle(
                        fontSize: 15,
                        height: 1.4,
                        color: HeroColors.inkSoft,
                      ),
                    )
                  else ...[
                    _BoardPeek(
                      quote: q,
                      missing: PuzzleLauncher.missingFor(
                        q,
                        startingLetters: startingLetters,
                        level: level,
                      ),
                    ),
                    const SizedBox(height: 18),
                    ChapterStrip(
                      level: level,
                      doneColor: HeroColors.gold,
                      idleColor: Color.alphaBlend(
                        HeroColors.ink.withValues(alpha: .28),
                        binding.deep,
                      ),
                      lineColor: HeroColors.ink.withValues(alpha: .22),
                    ),
                    const SizedBox(height: 18),
                    Selector<GameController, bool>(
                      selector: (_, game) => game.hasInProgress(q.id),
                      builder: (context, inProgress, _) => FilledButton.icon(
                        style: FilledButton.styleFrom(
                          backgroundColor: HeroColors.gold,
                          foregroundColor: HeroColors.onGold,
                          minimumSize: const Size.fromHeight(54),
                          textStyle: const TextStyle(
                            fontFamily: AppThemes.uiFont,
                            fontSize: 17,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        onPressed: play,
                        icon: const Icon(Icons.play_arrow_rounded, size: 24),
                        label: Text(
                          inProgress ? l10n.continuePlaying : l10n.playLevel,
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// The opening words of the next board as little tiles, gaps and all: it shows
/// what the game is without a word of explanation, and it is the real puzzle.
class _BoardPeek extends StatelessWidget {
  const _BoardPeek({required this.quote, required this.missing});

  final Quote quote;
  final int? missing;

  @override
  Widget build(BuildContext context) {
    final session = PuzzleSession(quote: quote);
    final m = missing;
    if (m != null) session.applyStarterLetters(m);

    // Whole words only, as many as fit in about sixteen cells.
    final words = <List<String?>>[];
    var used = 0;
    for (final word in session.cipherText.split(' ')) {
      final cells = [
        for (final ch in word.split(''))
          if (session.alphabet.isLetter(ch)) session.guesses[ch] ?? '',
      ];
      if (cells.isEmpty) continue;
      if (words.isNotEmpty && used + cells.length + 1 > 16) break;
      words.add(cells);
      used += cells.length + 1;
    }

    return ExcludeSemantics(
      child: LayoutBuilder(
        builder: (context, c) {
          final units = math.max(used - 1, 8);
          final w = math.min(26.0, (c.maxWidth / units) - 2);
          return MediaQuery.withNoTextScaling(
            child: Row(
              children: [
                for (final (i, cells) in words.indexed) ...[
                  if (i > 0) SizedBox(width: w * .55),
                  for (final ch in cells)
                    Container(
                      width: w,
                      height: w * 1.24,
                      margin: const EdgeInsets.only(right: 2),
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: ch!.isEmpty
                            ? HeroColors.ink.withValues(alpha: .10)
                            : HeroColors.tile,
                        borderRadius: BorderRadius.circular(w * .22),
                        border: ch.isEmpty
                            ? Border.all(
                                color: HeroColors.gold.withValues(alpha: .75),
                                width: 1.3,
                              )
                            : null,
                      ),
                      child: Text(
                        ch,
                        style: TextStyle(
                          fontSize: w * .62,
                          height: 1,
                          fontWeight: FontWeight.w700,
                          color: HeroColors.tileInk,
                        ),
                      ),
                    ),
                ],
              ],
            ),
          );
        },
      ),
    );
  }
}

/// Today's puzzle with the last seven days, so the streak is something you can
/// see growing.
class _DailyCard extends StatelessWidget {
  const _DailyCard({required this.locale});

  final String locale;

  @override
  Widget build(BuildContext context) {
    final repo = context.read<QuoteRepository>();
    final progress = context.watch<ProgressController>();
    final scheme = Theme.of(context).colorScheme;
    final palette = Theme.of(context).extension<GamePalette>()!;
    final l10n = AppLocalizations.of(context);
    final today = DateTime.now();
    final daily = selectDaily(repo.dailyPoolFor(locale), today);
    final done = progress.dailySolvedTodayFor(locale);
    final history = progress.statsFor(locale).dailyHistory;
    final missed = progress.hasMissedDayFor(locale);

    void open() =>
        PuzzleLauncher.open(context, daily.quote, daily: true, day: today);

    return PressableScale(
      child: Card(
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: open,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(18, 16, 16, 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Shrinks instead of wrapping: the German label at
                          // 320dp and large text is the worst case.
                          FittedBox(
                            fit: BoxFit.scaleDown,
                            child: Text(
                              l10n.homeDailyLabel,
                              maxLines: 1,
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w700,
                                letterSpacing: 1.2,
                                color: scheme.primary,
                              ),
                            ),
                          ),
                          const SizedBox(height: 4),
                          FittedBox(
                            fit: BoxFit.scaleDown,
                            child: Text(
                              '#${daily.number} · '
                              '${DateFormat.MMMMd(locale).format(today)}',
                              maxLines: 1,
                              softWrap: false,
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w700,
                                color: scheme.onSurface,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 12),
                    if (done)
                      Icon(Icons.check_circle, size: 30, color: palette.success)
                    else
                      FilledButton(
                        onPressed: open,
                        style: FilledButton.styleFrom(
                          minimumSize: const Size(64, 46),
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                        ),
                        child: Text(l10n.playLevel),
                      ),
                  ],
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    for (var back = 6; back >= 0; back--)
                      _DayDot(
                        // Noon, so a daylight-saving shift can never land the
                        // subtraction on the wrong calendar day.
                        day: DateTime(
                          today.year,
                          today.month,
                          today.day - back,
                          12,
                        ),
                        locale: locale,
                        solved: history,
                        isToday: back == 0,
                        onOpen: (day) => PuzzleLauncher.open(
                          context,
                          selectDaily(repo.dailyPoolFor(locale), day).quote,
                          daily: true,
                          day: day,
                        ),
                      ),
                  ],
                ),
                if (done || missed) ...[
                  const SizedBox(height: 12),
                  Text(
                    missed ? l10n.homeDailyMissed : l10n.homeDailySolved,
                    style: TextStyle(
                      fontSize: 13.5,
                      color: palette.textSecondary,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _DayDot extends StatelessWidget {
  const _DayDot({
    required this.day,
    required this.locale,
    required this.solved,
    required this.isToday,
    required this.onOpen,
  });

  final DateTime day;
  final String locale;
  final Map<String, bool> solved;
  final bool isToday;
  final ValueChanged<DateTime> onOpen;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final palette = Theme.of(context).extension<GamePalette>()!;
    String two(int n) => n.toString().padLeft(2, '0');
    final done =
        solved['${day.year.toString().padLeft(4, '0')}-'
            '${two(day.month)}-${two(day.day)}'] ==
        true;
    // Every day of the week opens its own puzzle, so a missed one can be made
    // up; the whole column is the target, not just the circle.
    return Expanded(
      child: Semantics(
        button: true,
        checked: done,
        label: DateFormat.MMMMEEEEd(locale).format(day),
        child: InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap: () => onOpen(day),
          child: ExcludeSemantics(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const SizedBox(height: 4),
                Container(
                  width: 26,
                  height: 26,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: done
                        ? palette.success
                        : scheme.onSurface.withValues(alpha: .06),
                    border: isToday && !done
                        ? Border.all(color: scheme.primary, width: 2)
                        : null,
                  ),
                  child: done
                      ? Icon(
                          Icons.check_rounded,
                          size: 16,
                          color: Theme.of(context).cardColor,
                        )
                      : null,
                ),
                const SizedBox(height: 4),
                Text(
                  DateFormat('EEEEE', locale).format(day),
                  style: TextStyle(
                    fontSize: 11.5,
                    fontWeight: isToday ? FontWeight.w700 : FontWeight.w500,
                    color: isToday ? scheme.onSurface : palette.textSecondary,
                  ),
                ),
                const SizedBox(height: 4),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// A half-finished puzzle from a pack. Hidden for the current level, whose own
/// card already says "Continue".
class _ContinuePackCard extends StatelessWidget {
  const _ContinuePackCard({required this.levelQuoteId});

  final String? levelQuoteId;

  @override
  Widget build(BuildContext context) {
    final repo = context.read<QuoteRepository>();
    final progress = context.watch<ProgressController>();
    final scheme = Theme.of(context).colorScheme;
    final palette = Theme.of(context).extension<GamePalette>()!;
    final l10n = AppLocalizations.of(context);
    // Its own Consumer: GameController notifies on every keystroke while Home
    // sits underneath the solving screen, and only this row may depend on it.
    return Consumer<GameController>(
      builder: (context, game, _) {
        // Global, not per language, so it is always the real last puzzle.
        final last = game.lastOpenGlobal();
        final quote = last == null ? null : repo.byId(last.quoteId);
        if (quote == null ||
            quote.id == levelQuoteId ||
            progress.isSolved(quote.id) ||
            !game.hasInProgress(quote.id)) {
          return const SizedBox.shrink();
        }
        return Padding(
          padding: const EdgeInsets.only(top: 12),
          child: PressableScale(
            child: Card(
              clipBehavior: Clip.antiAlias,
              child: InkWell(
                onTap: () =>
                    PuzzleLauncher.open(context, quote, packId: last!.packId),
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(16, 14, 12, 14),
                  child: Row(
                    children: [
                      Icon(
                        Icons.play_circle_outline_rounded,
                        color: scheme.primary,
                        size: 28,
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Text(
                          l10n.homeContinueSubtitle,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                            color: scheme.onSurface,
                          ),
                        ),
                      ),
                      Icon(Icons.chevron_right, color: palette.textFaint),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

/// One of the three quiet entries under the puzzles.
class _SmallTile extends StatelessWidget {
  const _SmallTile({
    required this.icon,
    required this.title,
    required this.value,
    required this.builder,
  });

  final IconData icon;
  final String title;
  final String value;
  final WidgetBuilder builder;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final palette = Theme.of(context).extension<GamePalette>()!;
    return Expanded(
      child: PressableScale(
        child: Card(
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: () => Navigator.of(
              context,
            ).push(MaterialPageRoute<void>(builder: builder)),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(8, 14, 8, 12),
              child: Column(
                children: [
                  Icon(icon, color: scheme.primary, size: 24),
                  const SizedBox(height: 8),
                  // One line per word at most: "Bulmaca paketleri" and
                  // "Statistiken" shrink a little instead of breaking inside
                  // a word on a 320dp phone.
                  Expanded(
                    child: Center(
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Text(
                          title.replaceFirst(' ', '\n'),
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 13,
                            height: 1.2,
                            fontWeight: FontWeight.w600,
                            color: scheme.onSurface,
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 6),
                  FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(
                      value,
                      style: TextStyle(
                        fontSize: 12.5,
                        color: palette.textSecondary,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _PremiumRow extends StatelessWidget {
  const _PremiumRow();

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final palette = Theme.of(context).extension<GamePalette>()!;
    final l10n = AppLocalizations.of(context);
    return PressableScale(
      child: Card(
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: () => Navigator.of(
            context,
          ).push(MaterialPageRoute(builder: (_) => const PaywallScreen())),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 13, 12, 13),
            child: Row(
              children: [
                Icon(
                  Icons.workspace_premium_outlined,
                  color: scheme.primary,
                  size: 26,
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l10n.goPremium,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 15.5,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        l10n.goPremiumSubtitleHome,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 13,
                          color: palette.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
                Icon(Icons.chevron_right, color: palette.textFaint),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Shown once to players who knew the game before 2.16. Nothing changes for
/// them until they say so here (or in Settings).
class _StyleNoticeCard extends StatelessWidget {
  const _StyleNoticeCard();

  @override
  Widget build(BuildContext context) {
    final settings = context.read<SettingsController>();
    final scheme = Theme.of(context).colorScheme;
    final palette = Theme.of(context).extension<GamePalette>()!;
    final l10n = AppLocalizations.of(context);
    return Card(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(18, 16, 18, 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l10n.styleNoticeTitle,
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w700,
                color: scheme.onSurface,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              l10n.styleNoticeBody,
              style: TextStyle(
                fontSize: 14,
                height: 1.4,
                color: palette.textSecondary,
              ),
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 10,
              runSpacing: 4,
              children: [
                FilledButton(
                  style: FilledButton.styleFrom(
                    minimumSize: const Size(64, 44),
                  ),
                  onPressed: () => settings.answerStyleNotice(accept: true),
                  child: Text(l10n.styleNoticeTry),
                ),
                TextButton(
                  style: TextButton.styleFrom(minimumSize: const Size(64, 44)),
                  onPressed: () => settings.answerStyleNotice(accept: false),
                  child: Text(l10n.styleNoticeKeep),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
