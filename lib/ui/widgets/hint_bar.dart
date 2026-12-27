import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../l10n/app_localizations.dart';
import '../../services/haptics_service.dart';
import '../../services/sound_service.dart';
import '../../state/economy_controller.dart';
import '../../state/game_controller.dart';
import '../theme/palette.dart';
import 'hint_sheet.dart';
import 'hold_repeat.dart';

/// The one-row toolbar above the keyboard: step back, "where?" (free), open a
/// letter, open a word, the hint balance, step forward.
///
/// Every helper names what it does and what it costs. Nothing here silently
/// greys out when the player runs dry: the letter and word buttons then open
/// the sheet that explains how hints are earned.
class HintBar extends StatefulWidget {
  const HintBar({
    super.key,
    this.spotNudge = 0,
    this.hintNudge = 0,
    this.moreNudge = 0,
    this.simple = false,
    this.onPrev,
    this.onNext,
  });

  /// First level: only the two helpers a newcomer needs, no balance, no
  /// cursor arrows.
  final bool simple;

  final VoidCallback? onPrev;
  final VoidCallback? onNext;

  /// Idle-nudge triggers from the puzzle screen: when one of these changes, the
  /// matching button plays a gentle "try me" pulse (see [_NudgePulse]). They are
  /// separate so a state flip (e.g. tokens hitting zero) never pulses a button
  /// the player wasn't actually nudged toward.
  final int spotNudge;
  final int hintNudge;
  final int moreNudge;

  @override
  State<HintBar> createState() => _HintBarState();
}

class _HintBarState extends State<HintBar> {
  /// Timer-free cooldown so rapid taps can't spend several hints before the
  /// chime and the reveal animation have played.
  int _cooldownUntilMs = 0;

  /// The cell the last "where?" pointed at, and how many letters its word still
  /// needs. The caption stays only while the cursor rests there.
  int? _spotIndex;
  int _spotMissing = 0;

  bool get _cooling => DateTime.now().millisecondsSinceEpoch < _cooldownUntilMs;

  void _spot() {
    final game = context.read<GameController>();
    final missing = game.spotNextWord();
    if (missing == 0) return;
    context.read<HapticsService>().tap();
    context.read<SoundService>().tap();
    setState(() {
      _spotIndex = game.selectedIndex;
      _spotMissing = missing;
    });
  }

  void _openSheet() {
    context.read<HapticsService>().tap();
    showHintSheet(context);
  }

  /// Reveals FIRST, then charges exactly what was uncovered, so a hint is never
  /// spent on nothing. The affordability check runs at tap time, never on the
  /// state of the last build.
  void _reveal({required bool word}) {
    if (_cooling) return;
    final game = context.read<GameController>();
    final economy = context.read<EconomyController>();
    if (!game.canRevealMore) return;
    final cost = word ? game.wordHintCost : 1;
    if (cost <= 0) return;
    if (!economy.premium && economy.tokens < cost) {
      _openSheet();
      return;
    }
    final revealed = word
        ? game.revealSelectedWord()
        : (game.revealSelected() ? 1 : 0);
    if (revealed > 0 && economy.spendHintTokens(revealed)) {
      context.read<SoundService>().hint();
      context.read<HapticsService>().wordComplete();
      _cooldownUntilMs = DateTime.now().millisecondsSinceEpoch + 450;
    }
  }

  @override
  Widget build(BuildContext context) {
    final economy = context.watch<EconomyController>();
    // watch: prices follow the cursor and the buttons must switch off the
    // moment the last letter is open.
    final game = context.watch<GameController>();
    final l10n = AppLocalizations.of(context);
    final palette = Theme.of(context).extension<GamePalette>()!;
    final open = game.canRevealMore;
    final wordCost = game.wordHintCost;
    final showCaption =
        _spotMissing > 0 && open && game.selectedIndex == _spotIndex;
    final motion = !MediaQuery.of(context).disableAnimations;

    final tools = [
      _NudgePulse(
        trigger: widget.spotNudge,
        child: _ToolButton(
          key: const ValueKey('hint-spot'),
          icon: Icons.center_focus_strong_outlined,
          label: l10n.hintSpot,
          onTap: open ? _spot : null,
        ),
      ),
      _NudgePulse(
        trigger: widget.hintNudge,
        child: _ToolButton(
          key: const ValueKey('hint-letter'),
          icon: Icons.lightbulb_outline_rounded,
          label: l10n.hintLetter,
          cost: economy.premium ? null : 1,
          onTap: open ? () => _reveal(word: false) : null,
        ),
      ),
      if (!widget.simple) ...[
        _ToolButton(
          key: const ValueKey('hint-word'),
          icon: Icons.short_text_rounded,
          label: l10n.hintWord,
          cost: economy.premium || wordCost == 0 ? null : wordCost,
          onTap: open && wordCost > 0 ? () => _reveal(word: true) : null,
        ),
        _NudgePulse(
          trigger: widget.moreNudge,
          child: _ToolButton(
            key: const ValueKey('hint-more'),
            balance: economy.premium ? '\u221E' : '${economy.tokens}',
            label: l10n.hintMore,
            onTap: _openSheet,
          ),
        ),
      ],
    ];

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // A fixed slot, so the caption appearing never moves the board.
        SizedBox(
          height: 24,
          child: AnimatedSwitcher(
            duration: Duration(milliseconds: motion ? 200 : 0),
            child: showCaption
                ? Semantics(
                    key: ValueKey('$_spotIndex-$_spotMissing'),
                    liveRegion: true,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Text(
                          _spotMissing == 1
                              ? l10n.hintSpotOne
                              : l10n.hintSpotMany(_spotMissing),
                          style: TextStyle(
                            fontSize: 13.5,
                            fontWeight: FontWeight.w600,
                            color: palette.textSecondary,
                          ),
                        ),
                      ),
                    ),
                  )
                : const SizedBox.shrink(),
          ),
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (!widget.simple)
              _StepButton(
                icon: Icons.chevron_left_rounded,
                label: l10n.actionPrev,
                onPressed: widget.onPrev,
              ),
            for (final t in tools) Flexible(child: t),
            if (!widget.simple)
              _StepButton(
                icon: Icons.chevron_right_rounded,
                label: l10n.actionNext,
                onPressed: widget.onNext,
              ),
          ],
        ),
      ],
    );
  }
}

/// Moves the cursor one letter; holding it down keeps walking.
class _StepButton extends StatelessWidget {
  const _StepButton({
    required this.icon,
    required this.label,
    required this.onPressed,
  });

  final IconData icon;
  final String label;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final palette = Theme.of(context).extension<GamePalette>()!;
    final scheme = Theme.of(context).colorScheme;
    return HoldRepeatDetector(
      onPressed: onPressed,
      child: IconButton(
        onPressed: onPressed == null ? null : () {},
        constraints: const BoxConstraints(minWidth: 44, minHeight: 56),
        padding: EdgeInsets.zero,
        icon: Icon(
          icon,
          size: 30,
          color: onPressed == null ? palette.textFaint : scheme.onSurface,
          semanticLabel: label,
        ),
      ),
    );
  }
}

/// A round helper with its name underneath and, when it costs something, the
/// price on its shoulder.
class _ToolButton extends StatelessWidget {
  const _ToolButton({
    super.key,
    this.icon,
    this.balance,
    required this.label,
    required this.onTap,
    this.cost,
  });

  final IconData? icon;

  /// Shown instead of an icon: how many hints the player owns.
  final String? balance;
  final String label;
  final int? cost;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final palette = Theme.of(context).extension<GamePalette>()!;
    final enabled = onTap != null;
    final ink = enabled ? scheme.primary : palette.textFaint;
    return Semantics(
      button: true,
      enabled: enabled,
      label: [label, ?balance, if (cost != null) '-$cost'].join(', '),
      onTap: onTap,
      excludeSemantics: true,
      child: ConstrainedBox(
        constraints: const BoxConstraints(minWidth: 48, maxWidth: 84),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(18),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 3, vertical: 3),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                SizedBox(
                  width: 54,
                  height: 42,
                  child: Stack(
                    alignment: Alignment.center,
                    clipBehavior: Clip.none,
                    children: [
                      Container(
                        width: 42,
                        height: 42,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: balance != null
                              ? palette.revealed.withValues(alpha: .16)
                              : Theme.of(context).cardTheme.color,
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: balance != null
                                ? palette.revealed.withValues(alpha: .55)
                                : scheme.onSurface.withValues(alpha: .14),
                          ),
                        ),
                        child: balance != null
                            ? FittedBox(
                                fit: BoxFit.scaleDown,
                                child: Padding(
                                  padding: const EdgeInsets.all(7),
                                  child: Text(
                                    balance!,
                                    style: TextStyle(
                                      fontSize: 17,
                                      height: 1,
                                      fontWeight: FontWeight.w700,
                                      color: palette.revealed,
                                    ),
                                  ),
                                ),
                              )
                            : Icon(icon, size: 23, color: ink),
                      ),
                      if (cost != null)
                        Positioned(
                          right: 0,
                          top: -2,
                          child: Container(
                            constraints: const BoxConstraints(minWidth: 20),
                            height: 20,
                            padding: const EdgeInsets.symmetric(horizontal: 5),
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              color: enabled
                                  ? palette.revealed
                                  : palette.textFaint,
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(
                                color: scheme.surface,
                                width: 1.5,
                              ),
                            ),
                            child: Text(
                              '$cost',
                              style: TextStyle(
                                fontSize: 11,
                                height: 1.1,
                                fontWeight: FontWeight.w700,
                                color: scheme.surface,
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
                const SizedBox(height: 3),
                FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    label,
                    maxLines: 1,
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: enabled
                          ? palette.textSecondary
                          : palette.textFaint,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Plays two gentle scale "swells" whenever [trigger] changes — the idle-nudge
/// cue that quietly draws the eye to a button ("stuck? try this") without the
/// urgency of a shake. Honors the system "remove animations" setting by passing
/// the child straight through, and rests at exactly 1.0 so an un-nudged button
/// is pixel-identical to before.
class _NudgePulse extends StatefulWidget {
  const _NudgePulse({required this.trigger, required this.child});

  final int trigger;
  final Widget child;

  @override
  State<_NudgePulse> createState() => _NudgePulseState();
}

class _NudgePulseState extends State<_NudgePulse>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 900),
  );

  @override
  void didUpdateWidget(_NudgePulse old) {
    super.didUpdateWidget(old);
    // trigger 0 is the "never nudged" rest value, so it never starts a pulse.
    if (widget.trigger != old.trigger && widget.trigger != 0) {
      _controller.forward(from: 0);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (MediaQuery.of(context).disableAnimations) return widget.child;
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        final t = _controller.value;
        // Two smooth humps (raised-cosine, always >= 0) so it swells +4% twice
        // and settles — never dips below rest, never reads as a glitch.
        final scale = 1 + ((1 - math.cos(t * 4 * math.pi)) / 2) * 0.04;
        return Transform.scale(scale: scale, child: child);
      },
      child: widget.child,
    );
  }
}
