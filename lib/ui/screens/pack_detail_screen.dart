import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../l10n/app_localizations.dart';
import '../../engine/quote_repository.dart';
import '../../models/pack.dart';
import '../../state/game_controller.dart';
import '../../state/progress_controller.dart';
import '../puzzle_launcher.dart';
import '../theme/app_themes.dart';
import '../theme/book_style.dart';
import '../theme/palette.dart';
import '../widgets/book_cover.dart';
import '../widgets/page_body.dart';

class PackDetailScreen extends StatelessWidget {
  const PackDetailScreen({super.key, required this.pack});

  final Pack pack;

  @override
  Widget build(BuildContext context) {
    final repo = context.read<QuoteRepository>();
    final progress = context.watch<ProgressController>();
    final game = context.watch<GameController>();
    final palette = Theme.of(context).extension<GamePalette>()!;
    final scheme = Theme.of(context).colorScheme;
    final locale = Localizations.localeOf(context).languageCode;
    final quotes = repo.forPack(pack, activeLocale: locale);

    final l10n = AppLocalizations.of(context);
    final style = BookStyle.forPack(pack.id);
    final solvedCount = quotes.where((q) => progress.isSolved(q.id)).length;
    final next = quotes.where((q) => !progress.isSolved(q.id)).firstOrNull;

    return Scaffold(
      appBar: AppBar(title: Text(pack.localizedTitle(l10n))),
      // SafeArea(bottom) keeps the last grid row clear of the system nav bar
      // under Android edge-to-edge.
      body: SafeArea(
        top: false,
        child: PageBody(
          child: CustomScrollView(
            slivers: [
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(20, 12, 20, 18),
                sliver: SliverToBoxAdapter(
                  child: Row(
                    children: [
                      SizedBox(
                        width: 104,
                        child: Hero(
                          tag: 'pack-${pack.id}',
                          child: Material(
                            type: MaterialType.transparency,
                            child: BookCover(
                              style: style,
                              title: pack.localizedTitle(l10n),
                              progress: quotes.isEmpty
                                  ? 0
                                  : solvedCount / quotes.length,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 20),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              pack.localizedTagline(l10n),
                              style: const TextStyle(
                                fontFamily: AppThemes.quoteFont,
                                fontSize: 18,
                                height: 1.35,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              '$solvedCount / ${quotes.length}',
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: palette.textSecondary,
                              ),
                            ),
                            if (next != null) ...[
                              const SizedBox(height: 12),
                              FilledButton.icon(
                                onPressed: () => PuzzleLauncher.open(
                                  context,
                                  next,
                                  packId: pack.id,
                                ),
                                icon: const Icon(Icons.play_arrow_rounded),
                                label: FittedBox(
                                  fit: BoxFit.scaleDown,
                                  child: Text(
                                    solvedCount > 0
                                        ? l10n.continuePlaying
                                        : l10n.playLevel,
                                  ),
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
                sliver: SliverGrid.builder(
                  gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                    maxCrossAxisExtent: 76,
                    mainAxisSpacing: 10,
                    crossAxisSpacing: 10,
                  ),
                  itemCount: quotes.length,
                  itemBuilder: (context, i) {
                    final quote = quotes[i];
                    final solved = progress.isSolved(quote.id);
                    // Priority: solved > in-progress > untouched. An in-progress tile
                    // (a saved, partly-filled attempt) gets a primary tint so resuming
                    // is obvious, distinct from both finished and never-started.
                    final inProgress = !solved && game.hasInProgress(quote.id);
                    final Color bg;
                    if (solved) {
                      bg = palette.success.withValues(alpha: .14);
                    } else if (inProgress) {
                      bg = scheme.primary.withValues(alpha: .12);
                    } else {
                      bg = Theme.of(context).cardTheme.color ?? scheme.surface;
                    }
                    return Material(
                      color: bg,
                      borderRadius: BorderRadius.circular(14),
                      child: InkWell(
                        borderRadius: BorderRadius.circular(14),
                        onTap: () {
                          PuzzleLauncher.open(context, quote, packId: pack.id);
                        },
                        child: Center(
                          child: solved
                              ? Icon(
                                  Icons.check,
                                  color: palette.success,
                                  size: 26,
                                )
                              : Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    FittedBox(
                                      fit: BoxFit.scaleDown,
                                      child: Text(
                                        '${i + 1}',
                                        style: TextStyle(
                                          fontSize: 17,
                                          fontWeight: FontWeight.w600,
                                          // textSecondary is the AA-verified token for
                                          // readable secondary text — never an ad-hoc
                                          // onSurface alpha the contrast test can't see.
                                          color: inProgress
                                              ? scheme.primary
                                              : palette.textSecondary,
                                        ),
                                      ),
                                    ),
                                    // A small "resume" dot marks a partly-filled attempt.
                                    if (inProgress) ...[
                                      const SizedBox(height: 3),
                                      Container(
                                        width: 5,
                                        height: 5,
                                        decoration: BoxDecoration(
                                          color: scheme.primary,
                                          shape: BoxShape.circle,
                                        ),
                                      ),
                                    ],
                                  ],
                                ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
