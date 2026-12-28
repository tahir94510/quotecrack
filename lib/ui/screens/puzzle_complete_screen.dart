import 'dart:typed_data';
import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../l10n/app_localizations.dart';
import '../../config/app_config.dart';
import '../../engine/daily_puzzle.dart';
import '../../engine/quote_repository.dart';
import '../../models/achievement.dart';
import '../../models/pack.dart';
import '../../models/quote.dart';
import '../../services/ads/ads_service.dart';
import '../../services/notifications/notification_service.dart';
import '../../services/review_service.dart';
import '../../services/share_service.dart';
import '../../services/sound_service.dart';
import '../../state/economy_controller.dart';
import '../../state/game_controller.dart';
import '../../state/progress_controller.dart';
import '../../state/settings_controller.dart';
import '../puzzle_launcher.dart';
import '../theme/app_themes.dart';
import '../theme/book_style.dart';
import '../theme/palette.dart';
import '../widgets/achievement_tile.dart';
import '../widgets/banner_ad_slot.dart';
import '../widgets/chapter_strip.dart';
import '../widgets/confetti_burst.dart';
import '../widgets/quote_card.dart';
import '../widgets/scale_safe.dart';
import '../widgets/stat_chip.dart';
import 'home_screen.dart';

/// Post-solve celebration: full quote with attribution, solve stats, share
/// (for the daily), and the next-puzzle flow. This screen is where the
/// interstitial cadence and the review prompt live.
class PuzzleCompleteScreen extends StatefulWidget {
  const PuzzleCompleteScreen({super.key});

  @override
  State<PuzzleCompleteScreen> createState() => _PuzzleCompleteScreenState();
}

class _PuzzleCompleteScreenState extends State<PuzzleCompleteScreen> {
  bool _recorded = false;
  final GlobalKey _cardKey = GlobalKey();
  List<Achievement> _newAchievements = const [];

  /// The daily streak AFTER this solve is recorded. Captured post-record (the
  /// screen reads controllers, so it would otherwise show the pre-solve value —
  /// e.g. "0 day streak" on a first daily). Drives the streak chip, which is
  /// hidden until this is >= 1 so a meaningless "0-day streak" never shows.
  int _streak = 0;

  /// Hints this solve paid out, shown as a chip; 0 hides it.
  int _earnedHints = 0;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _recordOnce());
  }

  Future<void> _recordOnce() async {
    if (_recorded || !mounted) return;
    _recorded = true;

    final game = context.read<GameController>();
    final progress = context.read<ProgressController>();
    final economy = context.read<EconomyController>();
    final session = game.session;
    if (session == null) return;

    // Replays of an already-solved puzzle never earn tokens, advance the
    // interstitial cadence, or trigger prompts — otherwise the shortest
    // puzzle would become a free hint-token farm.
    final firstSolve = !progress.isSolved(session.quote.id);

    final fresh = await progress.recordSolve(
      quoteId: session.quote.id,
      solveTime: game.elapsed,
      hintsUsed: game.hintsUsed,
      isDaily: game.isDaily,
      dailyDay: game.dailyDay,
      // Record into the puzzle's own language so each language keeps its own
      // solves, streak and pack progress.
      locale: session.quote.locale,
      isLevel: game.level != null,
      // A board that opened mostly filled in can't set a speed record.
      countsForBestTime: session.givenShare <= AppConfig.bestTimeMaxGivenShare,
    );

    // Capture the streak AFTER recording so the chip shows the post-solve value
    // (e.g. "1 day streak" on a first daily, never the pre-solve "0").
    final streak = progress.displayStreakFor(session.quote.locale);
    if (mounted) {
      setState(() {
        _newAchievements = fresh;
        _streak = streak;
      });
      if (fresh.isNotEmpty) context.read<SoundService>().achievement();
    }

    if (firstSolve) {
      final level = game.level;
      final earned = economy.onPuzzleCompleted(
        clean: game.hintsUsed == 0,
        daily: game.isDaily,
        chapterDone: level != null && level % AppConfig.levelsPerChapter == 0,
      );
      if (mounted) setState(() => _earnedHints = earned);
      // The interstitial (every Nth solve, with a cooldown) waits until the
      // player has read the quote and moves on; see [_leave]. It never covers
      // the result itself. The review prompt fires once, after the Nth solve.
      _interstitialDue = economy.completedCount;
      await ReviewService().maybeRequestReview(
        totalSolved: progress.aggregate.totalSolved,
      );
    }
  }

  /// Lifetime solve count to check the interstitial cadence against when the
  /// player leaves; null for replays, which never lead to an ad.
  int? _interstitialDue;
  bool _leaving = false;

  /// Every way off this screen goes through here: at most one interstitial,
  /// at the natural break after the score screen, then [go].
  Future<void> _leave(VoidCallback go) async {
    if (_leaving) return;
    _leaving = true;
    final due = _interstitialDue;
    _interstitialDue = null;
    if (due != null) {
      await context.read<AdsService>().maybeShowInterstitial(
        completedCount: due,
      );
    }
    if (mounted) go();
  }

  /// Returns to Home with ONE clean transition from any flow (normal play,
  /// first-run or replay tutorial). The old `popUntil((r) => r.isFirst)` revealed
  /// whatever sat under the complete screen first — e.g. the Settings page under
  /// the replay tutorial — flashing it before Home ("another panel opens, then
  /// closes"). pushAndRemoveUntil fades a fresh Home in via the app's page
  /// transition and removes everything beneath, so there is no intermediate
  /// flash. Home rebuilds from the controllers (via watch), so the post-solve
  /// state (daily "Solved!", streak) is up to date.
  void _goHome() {
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (_) => const HomeScreen()),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    final game = context.read<GameController>();
    final repo = context.read<QuoteRepository>();
    final settingsController = context.watch<SettingsController>();
    final session = game.session;
    final scheme = Theme.of(context).colorScheme;
    final l10n = AppLocalizations.of(context);

    // The one-time streak-protection invite: the moment a player finishes
    // their first daily is when a reminder is most welcome — and Settings
    // is where nobody would find it on their own.
    final showReminderNudge =
        game.isDaily &&
        context.read<NotificationService>().supported &&
        !settingsController.settings.reminderEnabled &&
        !settingsController.settings.reminderNudgeDone;

    if (session == null) return const Scaffold(body: SizedBox.shrink());

    final quote = session.quote;
    final minutes = game.elapsed.inMinutes;
    final seconds = (game.elapsed.inSeconds % 60).toString().padLeft(2, '0');

    // A fresh achievement (or a weekly streak milestone) upgrades the
    // confetti; the key swap replays the burst when achievements land a
    // frame after entry.
    final streak = _streak;
    final bigCelebration =
        _newAchievements.isNotEmpty ||
        (game.isDaily && streak > 0 && streak % 7 == 0);

    return Stack(
      children: [
        Scaffold(
          appBar: AppBar(
            leading: IconButton(
              icon: const Icon(Icons.close),
              onPressed: () => _leave(_goHome),
            ),
            title: Text(
              game.isDaily
                  ? l10n.completeDailyTitle
                  : game.level != null
                  ? l10n.levelTitle(game.level!)
                  : l10n.completeTitle,
            ),
          ),
          body: SafeArea(
            child:
                // Cap + center the celebration content on large screens; the
                // confetti below still covers the full viewport.
                Align(
                  alignment: Alignment.topCenter,
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 560),
                    child: Column(
                      children: [
                        Expanded(
                          // Short content sits in the middle of a tall screen
                          // instead of leaving a hole above the buttons.
                          child: LayoutBuilder(
                            builder: (context, box) => SingleChildScrollView(
                              padding: const EdgeInsets.fromLTRB(24, 12, 24, 8),
                              child: ConstrainedBox(
                                constraints: BoxConstraints(
                                  minHeight: math.max(0, box.maxHeight - 20),
                                ),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment:
                                      CrossAxisAlignment.stretch,
                                  children: [
                                    _PageTurn(
                                      child: QuoteCard(
                                        quote: quote,
                                        style: _binding(game),
                                        boundaryKey: _cardKey,
                                      ),
                                    ),
                                    // Optional "About this quote" context — rendered
                                    // only when the quote carries a note, so the screen
                                    // stays clean for the (current) majority without one.
                                    if (quote.note != null &&
                                        quote.note!.trim().isNotEmpty) ...[
                                      const SizedBox(height: 16),
                                      _StaggeredEntrance(
                                        index: 3,
                                        child: _AboutQuoteCard(
                                          note: quote.note!.trim(),
                                        ),
                                      ),
                                    ],
                                    const SizedBox(height: 18),
                                    // Wrap, not Row: with three chips (daily) on a narrow
                                    // phone the row overflowed; now extras flow to a new line.
                                    _StaggeredEntrance(
                                      index: 3,
                                      child: Wrap(
                                        alignment: WrapAlignment.center,
                                        spacing: 10,
                                        runSpacing: 8,
                                        children: [
                                          StatChip(
                                            icon: Icons.timer_outlined,
                                            label: '$minutes:$seconds',
                                          ),
                                          if (session.instantCheck &&
                                              game.mistakes == 0 &&
                                              game.hintsUsed == 0)
                                            StatChip(
                                              icon: Icons.star_outline_rounded,
                                              label: l10n.solveFlawless,
                                            ),
                                          StatChip(
                                            icon: Icons.lightbulb_outline,
                                            label: l10n.solveHints(
                                              game.hintsUsed,
                                            ),
                                          ),
                                          if (_earnedHints > 0)
                                            StatChip(
                                              icon: Icons.add_circle_outline,
                                              label: l10n.hintEarned(
                                                _earnedHints,
                                              ),
                                            ),
                                          // Only show the streak chip once there is a
                                          // real streak (>=1) — a "0 day streak" is
                                          // meaningless.
                                          if (game.isDaily && streak >= 1)
                                            StatChip(
                                              icon: Icons
                                                  .local_fire_department_outlined,
                                              label: l10n.solveStreak(streak),
                                            ),
                                        ],
                                      ),
                                    ),
                                    if (game.level != null) ...[
                                      const SizedBox(height: 22),
                                      _StaggeredEntrance(
                                        index: 4,
                                        child: ChapterStrip(
                                          level: game.level! + 1,
                                          doneColor: scheme.primary,
                                          idleColor: Color.alphaBlend(
                                            scheme.onSurface.withValues(
                                              alpha: .16,
                                            ),
                                            scheme.surface,
                                          ),
                                          lineColor: scheme.onSurface
                                              .withValues(alpha: .14),
                                        ),
                                      ),
                                    ],
                                    if (_newAchievements.isNotEmpty) ...[
                                      const SizedBox(height: 16),
                                      Text(
                                        l10n.achievementsUnlockedHeader(
                                          _newAchievements.length,
                                        ),
                                        textAlign: TextAlign.center,
                                        style: TextStyle(
                                          fontSize: 12,
                                          fontWeight: FontWeight.w700,
                                          letterSpacing: 1.2,
                                          color: scheme.primary,
                                        ),
                                      ),
                                      const SizedBox(height: 10),
                                      for (final e
                                          in _newAchievements.asMap().entries)
                                        _StaggeredEntrance(
                                          index: e.key,
                                          child: Padding(
                                            padding: const EdgeInsets.only(
                                              bottom: 10,
                                            ),
                                            child: AchievementTile(
                                              achievement: e.value,
                                              justUnlocked: true,
                                            ),
                                          ),
                                        ),
                                    ],
                                    if (showReminderNudge) ...[
                                      const SizedBox(height: 20),
                                      _ReminderNudgeCard(
                                        controller: settingsController,
                                      ),
                                    ],
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                        // Actions stay pinned above the banner so "Back to menu" is
                        // always reachable without scrolling — on 360x800 phones the
                        // buttons used to sit below the fold inside the list.
                        ScaleSafe(
                          child: Padding(
                            padding: const EdgeInsets.fromLTRB(24, 8, 24, 10),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                _PrimaryAction(
                                  nextInPack: _nextInPack(repo, game),
                                  packId: game.originPackId,
                                  onLeave: _leave,
                                ),
                                const SizedBox(height: 10),
                                Row(
                                  children: [
                                    Expanded(
                                      child: OutlinedButton.icon(
                                        onPressed: () => game.isDaily
                                            ? _shareDaily(context)
                                            : _shareQuote(quote),
                                        icon: const Icon(
                                          Icons.share_outlined,
                                          size: 20,
                                        ),
                                        label: FittedBox(
                                          fit: BoxFit.scaleDown,
                                          child: Text(
                                            game.isDaily
                                                ? l10n.shareResult
                                                : l10n.shareQuote,
                                            maxLines: 1,
                                          ),
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 10),
                                    OutlinedButton(
                                      onPressed: () => _leave(_goHome),
                                      child: Icon(
                                        Icons.home_outlined,
                                        semanticLabel: l10n.backToMenu,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                        const BannerAdSlot(slotName: 'complete'),
                      ],
                    ),
                  ),
                ),
          ),
        ),
        // Celebration confetti overlays the WHOLE screen — including the
        // AppBar — so the burst is never clipped under the header. It ignores
        // pointers and skips entirely for reduced-motion users; the key swap
        // replays a bigger burst when fresh achievements land a frame later.
        Positioned.fill(
          child: ConfettiBurst(
            key: ValueKey(bigCelebration),
            particleCount: bigCelebration ? 150 : 100,
          ),
        ),
      ],
    );
  }

  /// The cloth of the book this puzzle belongs to: its pack, its chapter, or
  /// for the daily the pack its quote was drawn from.
  static BookStyle _binding(GameController game) {
    final level = game.level;
    if (level != null) {
      return BookStyle.forChapter(ChapterStrip.chapterOf(level));
    }
    return BookStyle.forPack(
      game.originPackId ?? game.session?.quote.category ?? 'literature',
    );
  }

  /// Shares the card as a picture with the quote and the store link as text.
  /// Falls back to text alone if the picture can't be made.
  Future<void> _shareQuote(Quote quote) async {
    final text =
        '${quote.quoted}\n\u{2014} ${quote.author}\n\n'
        '${AppConfig.appName}: ${AppConfig.listingUrl}';
    Uint8List? png;
    try {
      final image = await QuoteCard.capture(_cardKey);
      final data = await image?.toByteData(format: ui.ImageByteFormat.png);
      image?.dispose();
      png = data?.buffer.asUint8List();
    } catch (_) {
      png = null;
    }
    await const ShareService().share(text, png: png);
  }

  void _shareDaily(BuildContext context) {
    final game = context.read<GameController>();
    final progress = context.read<ProgressController>();
    final l10n = AppLocalizations.of(context);
    const share = ShareService();
    final number = puzzleNumberFor(game.dailyDay ?? DateTime.now());
    final solvedIn = l10n.shareSolvedIn(
      ShareService.formatSolveTime(game.elapsed),
    );
    final streak = progress.displayStreakFor(
      game.session?.quote.locale ?? 'en',
    );
    final streakPart = streak >= 2
        ? '  \u{1F525} ${l10n.solveStreak(streak)}'
        : '';
    final text =
        '${AppConfig.appName} #$number \u{00B7} '
        '$solvedIn, ${l10n.solveHints(game.hintsUsed)}$streakPart\n'
        '${AppConfig.listingUrl}';
    share.share(text);
  }

  /// Next unsolved quote in the originating pack, easiest-first.
  Quote? _nextInPack(QuoteRepository repo, GameController game) {
    final packId = game.originPackId;
    if (packId == null) return null;
    final progress = context.read<ProgressController>();
    final quotes = repo.forPack(
      Pack.byId(packId),
      activeLocale: game.session?.quote.locale ?? 'en',
    );
    for (final q in quotes) {
      if (!progress.isSolved(q.id) && q.id != game.session?.quote.id) {
        return q;
      }
    }
    return null;
  }
}

/// The one big button always leads to another puzzle: the next one in the pack
/// the player came from, otherwise their current level. "Back to menu" used to
/// be the only way on from the first puzzle and the daily.
class _PrimaryAction extends StatelessWidget {
  const _PrimaryAction({
    required this.nextInPack,
    required this.packId,
    required this.onLeave,
  });

  final Quote? nextInPack;
  final String? packId;
  final void Function(VoidCallback go) onLeave;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    // watch: the level number moves on a frame after entry, once the solve
    // has been recorded.
    final progress = context.watch<ProgressController>();
    final locale = Localizations.localeOf(context).languageCode;
    final next = nextInPack;
    if (next == null &&
        PuzzleLauncher.nextLevelQuote(
              context.read<QuoteRepository>(),
              progress,
              locale,
            ) ==
            null) {
      return const SizedBox.shrink(); // every level solved
    }
    return SizedBox(
      width: double.infinity,
      child: FilledButton.icon(
        onPressed: () => onLeave(() {
          if (next != null) {
            PuzzleLauncher.open(context, next, packId: packId, replace: true);
          } else {
            PuzzleLauncher.openNextLevel(context, replace: true);
          }
        }),
        icon: const Icon(Icons.arrow_forward),
        label: Text(
          next != null
              ? l10n.nextPuzzle
              : l10n.continueToLevel(progress.levelFor(locale)),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
      ),
    );
  }
}

/// One-time invite to enable the daily reminder, shown right after a daily
/// solve. Either answer dismisses it forever; the time (default 9:00) can
/// be changed later in Settings.
class _ReminderNudgeCard extends StatelessWidget {
  const _ReminderNudgeCard({required this.controller});

  final SettingsController controller;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final palette = Theme.of(context).extension<GamePalette>()!;
    final cardColor = Theme.of(context).cardColor;
    final l10n = AppLocalizations.of(context);
    return Container(
      // A branded, on-"Ink & Gold" card: a faint gold sheen over the card
      // surface and a soft gold hairline, so the invite reads as a crafted
      // moment instead of the plain grey panel it used to be.
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: scheme.primary.withValues(alpha: .28),
          width: 1.2,
        ),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color.alphaBlend(scheme.primary.withValues(alpha: .08), cardColor),
            cardColor,
          ],
        ),
      ),
      padding: const EdgeInsets.fromLTRB(18, 18, 18, 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const _GoldMedallion(
                icon: Icons.notifications_active_rounded,
                size: 46,
                iconSize: 24,
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Text(
                  l10n.reminderNudgeTitle,
                  style: TextStyle(
                    fontWeight: FontWeight.w800,
                    fontSize: 17,
                    color: scheme.onSurface,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            l10n.reminderNudgeBody,
            style: TextStyle(
              fontSize: 13.5,
              height: 1.45,
              // AA-compliant on every theme (replaces onSurface@.6).
              color: palette.textSecondary,
            ),
          ),
          const SizedBox(height: 16),
          // Full-width stacked actions: the primary choice is prominent and
          // both buttons share one clean alignment at any text size (the old
          // right-wrapped pair stacked unevenly on some devices).
          SizedBox(
            width: double.infinity,
            child: FilledButton.icon(
              onPressed: () async {
                // Same unified flow as Settings: the system prompt appears the
                // first time, and if notifications are already blocked the OS
                // settings page opens directly — no extra in-app dialog. Either
                // way the one-time nudge is done.
                await controller.setReminder(enabled: true);
                await controller.markReminderNudgeDone();
              },
              icon: const Icon(Icons.check_rounded, size: 20),
              label: Text(l10n.remindMeDaily),
            ),
          ),
          const SizedBox(height: 4),
          SizedBox(
            width: double.infinity,
            child: TextButton(
              onPressed: () => controller.markReminderNudgeDone(),
              child: Text(l10n.reminderNudgeNo),
            ),
          ),
        ],
      ),
    );
  }
}

/// A circular champagne-gold medallion built from the app's REAL brand golds
/// (the streak flame + the primary accent), not Material's seed-derived
/// `tertiary` — which resolves to an off-brand hue and made the old crown/icon
/// gradients look inconsistent. Shared by the reminder invite and the premium
/// celebration so both wear the same badge.
class _GoldMedallion extends StatelessWidget {
  const _GoldMedallion({
    required this.icon,
    required this.size,
    required this.iconSize,
  });

  final IconData icon;
  final double size;
  final double iconSize;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final palette = Theme.of(context).extension<GamePalette>()!;
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [palette.streakFlame, scheme.primary],
        ),
        boxShadow: [
          BoxShadow(
            color: scheme.primary.withValues(alpha: .32),
            blurRadius: size * 0.3,
            offset: Offset(0, size * 0.08),
          ),
        ],
      ),
      child: Icon(icon, size: iconSize, color: scheme.onPrimary),
    );
  }
}

/// "About this quote": a quiet, optional context card shown after a solve when
/// the quote carries a [Quote.note] — who said it, from where, why it matters.
/// Absent for most quotes today, so the screen stays uncluttered until the
/// dataset is enriched language by language.
class _AboutQuoteCard extends StatelessWidget {
  const _AboutQuoteCard({required this.note});

  final String note;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final palette = Theme.of(context).extension<GamePalette>()!;
    final l10n = AppLocalizations.of(context);
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 14),
      decoration: BoxDecoration(
        color: scheme.onSurface.withValues(alpha: .04),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.info_outline, size: 15, color: palette.textSecondary),
              const SizedBox(width: 6),
              Flexible(
                child: Text(
                  l10n.aboutThisQuote,
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 1.0,
                    color: palette.textSecondary,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          // A hairline separates the label from the context, giving the card a
          // quiet "card within the card" structure without a heavy border.
          Container(height: 1, color: scheme.onSurface.withValues(alpha: .07)),
          const SizedBox(height: 10),
          Text(
            note,
            style: TextStyle(
              fontFamily: AppThemes
                  .quoteFont, // echo the quote's own literary serif voice
              fontSize: 14.5,
              height: 1.5,
              color: scheme.onSurface,
            ),
          ),
        ],
      ),
    );
  }
}

/// The finished page swings up into place, like a leaf being turned over.
class _PageTurn extends StatelessWidget {
  const _PageTurn({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    if (MediaQuery.of(context).disableAnimations) return child;
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: const Duration(milliseconds: 640),
      curve: Curves.easeOutBack,
      child: child,
      builder: (context, t, child) => Opacity(
        opacity: t.clamp(0.0, 1.0),
        child: Transform(
          alignment: Alignment.bottomCenter,
          transform: Matrix4.identity()
            ..setEntry(3, 2, .0011)
            ..rotateX((1 - t) * 1.1),
          child: child,
        ),
      ),
    );
  }
}

/// A staggered fade-and-rise entrance: each indexed child cascades in (later
/// indices start later) instead of popping — used for the celebration's quote
/// block and for freshly unlocked achievement tiles. Honors the system
/// "reduce motion" setting by rendering the child instantly.
class _StaggeredEntrance extends StatelessWidget {
  const _StaggeredEntrance({required this.index, required this.child});

  final int index;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    if (MediaQuery.of(context).disableAnimations) return child;
    final start = (index * 0.18).clamp(0.0, 0.8).toDouble();
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: const Duration(milliseconds: 900),
      curve: Interval(start, 1, curve: Curves.easeOutBack),
      builder: (context, t, child) => Opacity(
        opacity: t.clamp(0.0, 1.0),
        child: Transform.translate(
          offset: Offset(0, (1 - t) * 14),
          child: child,
        ),
      ),
      child: child,
    );
  }
}
