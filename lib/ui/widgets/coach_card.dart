import 'package:flutter/material.dart';

import '../../l10n/app_localizations.dart';
import '../../state/game_controller.dart';
import '../theme/palette.dart';

/// The whole tutorial: one line above the board of the first two levels that
/// reacts to what the player just did. There are no pages to read before the
/// first move; the rules are explained while they are being used.
class CoachCard extends StatelessWidget {
  const CoachCard({super.key, required this.game, required this.numberClues});

  final GameController game;
  final bool numberClues;

  /// Whether [game]'s current puzzle is one of the coached levels.
  static bool appliesTo(GameController game) {
    final level = game.level;
    if (level == null || level > 2 || game.completed || game.reviewingSolved) {
      return false;
    }
    // Level 2 only introduces the helpers. The card stays for the whole level,
    // so the board never jumps under the player's finger.
    return true;
  }

  static bool _hasPlayed(GameController game) {
    final s = game.session;
    return s != null && s.guesses.length > s.given.length;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final scheme = Theme.of(context).colorScheme;
    final palette = Theme.of(context).extension<GamePalette>()!;
    final motion = !MediaQuery.of(context).disableAnimations;

    final (IconData icon, String text) = switch (game.level) {
      1 when game.lastInputWrong => (Icons.refresh_rounded, l10n.coachWrong),
      1 when _hasPlayed(game) => (Icons.check_rounded, l10n.coachSame),
      1 => (
        Icons.touch_app_outlined,
        numberClues ? l10n.coachStart : l10n.coachStartLetters,
      ),
      _ => (Icons.lightbulb_outline, l10n.coachHint),
    };

    return Semantics(
      liveRegion: true,
      child: AnimatedSwitcher(
        duration: Duration(milliseconds: motion ? 220 : 0),
        child: Container(
          key: ValueKey(text),
          width: double.infinity,
          padding: const EdgeInsets.fromLTRB(14, 12, 16, 12),
          decoration: BoxDecoration(
            color: Color.alphaBlend(
              scheme.primary.withValues(alpha: .10),
              Theme.of(context).cardColor,
            ),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: scheme.primary.withValues(alpha: .28)),
          ),
          child: Row(
            children: [
              Icon(icon, size: 22, color: scheme.primary),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  text,
                  style: TextStyle(
                    fontSize: 14.5,
                    height: 1.35,
                    color: palette.guessText,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
