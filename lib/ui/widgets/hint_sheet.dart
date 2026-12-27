import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../config/app_config.dart';
import '../../l10n/app_localizations.dart';
import '../../services/ads/ads_service.dart';
import '../../state/economy_controller.dart';
import '../screens/paywall_screen.dart';
import '../theme/app_themes.dart';
import '../theme/palette.dart';

/// Explains the whole hint economy on one sheet: what each helper does and
/// costs, how hints are earned, and the two ways to get more right now.
Future<void> showHintSheet(BuildContext context) => showModalBottomSheet<void>(
  context: context,
  isScrollControlled: true,
  useSafeArea: true,
  showDragHandle: true,
  backgroundColor: Theme.of(context).colorScheme.surface,
  constraints: const BoxConstraints(maxWidth: 560),
  builder: (_) => const HintSheet(),
);

class HintSheet extends StatefulWidget {
  const HintSheet({super.key});

  @override
  State<HintSheet> createState() => _HintSheetState();
}

class _HintSheetState extends State<HintSheet> {
  bool _busy = false;

  /// A reward is only ever paid for a video that was really watched: the button
  /// is live only while one is loaded, and backing out grants nothing.
  Future<void> _watch() async {
    if (_busy) return;
    final ads = context.read<AdsService>();
    final economy = context.read<EconomyController>();
    setState(() => _busy = true);
    try {
      if (await ads.showRewardedForHints()) economy.grantRewardedTokens();
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final economy = context.watch<EconomyController>();
    final ads = context.read<AdsService>();
    final palette = Theme.of(context).extension<GamePalette>()!;
    final scheme = Theme.of(context).colorScheme;

    Widget row(IconData icon, String text, {String? gain}) => Padding(
      padding: const EdgeInsets.symmetric(vertical: 7),
      child: Row(
        children: [
          Icon(icon, size: 22, color: scheme.primary),
          const SizedBox(width: 14),
          Expanded(
            child: Text(
              text,
              style: TextStyle(
                fontSize: 14.5,
                height: 1.35,
                color: scheme.onSurface,
              ),
            ),
          ),
          if (gain != null) ...[
            const SizedBox(width: 10),
            Text(
              gain,
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w700,
                color: palette.revealed,
              ),
            ),
          ],
        ],
      ),
    );

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(24, 0, 24, 20),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            l10n.hintSheetTitle,
            style: const TextStyle(
              fontFamily: AppThemes.quoteFont,
              fontSize: 26,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            economy.premium
                ? l10n.hintUnlimited
                : l10n.hintBalanceLeft(economy.tokens),
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w600,
              color: palette.revealed,
            ),
          ),
          const SizedBox(height: 12),
          row(Icons.center_focus_strong_outlined, l10n.hintHowSpot),
          row(Icons.lightbulb_outline_rounded, l10n.hintHowLetter),
          row(Icons.short_text_rounded, l10n.hintHowWord),
          if (!economy.premium) ...[
            const SizedBox(height: 10),
            Divider(color: scheme.onSurface.withValues(alpha: .12)),
            const SizedBox(height: 10),
            Text(
              l10n.hintEarnTitle,
              style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 4),
            row(
              Icons.star_outline_rounded,
              l10n.hintEarnSolve,
              gain: '+${AppConfig.tokensPerCleanSolve}',
            ),
            row(
              Icons.today_outlined,
              l10n.hintEarnDaily,
              gain: '+${AppConfig.tokensPerDaily}',
            ),
            row(
              Icons.flag_outlined,
              l10n.hintEarnChapter,
              gain: '+${AppConfig.tokensPerChapter}',
            ),
            const SizedBox(height: 14),
            if (ads.supported)
              ValueListenableBuilder<bool>(
                valueListenable: ads.rewardedAvailable,
                builder: (context, ready, _) => FilledButton.icon(
                  onPressed: ready && !_busy ? _watch : null,
                  icon: const Icon(Icons.play_circle_outline_rounded),
                  label: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(
                      ready
                          ? l10n.hintWatch(AppConfig.tokensPerRewardedAd)
                          : l10n.hintWatchLoading,
                    ),
                  ),
                ),
              ),
            TextButton(
              onPressed: () {
                final navigator = Navigator.of(context);
                navigator.pop();
                navigator.push(
                  MaterialPageRoute(builder: (_) => const PaywallScreen()),
                );
              },
              child: Text(l10n.hintUnlimited, textAlign: TextAlign.center),
            ),
          ],
        ],
      ),
    );
  }
}
