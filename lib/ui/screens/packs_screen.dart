import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../engine/quote_repository.dart';
import '../../l10n/app_localizations.dart';
import '../../models/pack.dart';
import '../../state/economy_controller.dart';
import '../../state/progress_controller.dart';
import '../theme/book_style.dart';
import '../theme/palette.dart';
import '../widgets/book_cover.dart';
import '../widgets/entrance.dart';
import '../widgets/page_body.dart';
import '../widgets/pressable_scale.dart';
import 'pack_detail_screen.dart';
import 'paywall_screen.dart';

/// The library: every pack is a book on a shelf. How many stand side by side
/// follows the width, from two on a small phone to five on a tablet.
class PacksScreen extends StatelessWidget {
  const PacksScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final repo = context.read<QuoteRepository>();
    final progress = context.watch<ProgressController>();
    final premium = context.select<EconomyController, bool>((e) => e.premium);
    final palette = Theme.of(context).extension<GamePalette>()!;
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).languageCode;
    final textScale = MediaQuery.textScalerOf(context).scale(1);

    Widget heading(String title, {String? note}) => Padding(
      padding: const EdgeInsets.fromLTRB(2, 24, 2, 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
          ),
          if (note != null)
            Padding(
              padding: const EdgeInsets.only(top: 4),
              child: Text(
                note,
                style: TextStyle(
                  fontSize: 13.5,
                  height: 1.35,
                  color: palette.textSecondary,
                ),
              ),
            ),
        ],
      ),
    );

    List<_Book> books(Set<PackKind> kinds) => [
      for (final pack in Pack.catalog.where((p) => kinds.contains(p.kind)))
        if (repo.forPack(pack, activeLocale: locale) case final quotes
            when quotes.isNotEmpty)
          _Book(
            pack: pack,
            total: quotes.length,
            solved: quotes.where((q) => progress.isSolved(q.id)).length,
            locked: pack.premiumOnly && !premium,
          ),
    ];

    return Scaffold(
      appBar: AppBar(title: Text(l10n.puzzlePacks)),
      body: PageBody(
        child: LayoutBuilder(
          builder: (context, c) {
            // Large text needs room under the books more than a third column.
            final wide = textScale > 1.25 ? 150.0 : 112.0;
            final columns = ((c.maxWidth - 40 + 14) / (wide + 14))
                .floor()
                .clamp(2, 5);

            List<Widget> shelf(List<_Book> items) => [
              for (var r = 0; r < items.length; r += columns)
                Entrance(
                  index: r ~/ columns,
                  child: Padding(
                    padding: const EdgeInsets.only(bottom: 14),
                    child: _Shelf(
                      books: items.skip(r).take(columns).toList(),
                      columns: columns,
                    ),
                  ),
                ),
            ];

            final ladder = books({PackKind.difficulty, PackKind.shortform});
            final themed = books({PackKind.themed});
            final bonus = books({PackKind.premium});
            return ListView(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 28),
              children: [
                if (themed.isNotEmpty) ...[
                  heading(l10n.packsSectionThemed),
                  ...shelf(themed),
                ],
                if (bonus.isNotEmpty) ...[
                  heading(l10n.sectionPremium),
                  ...shelf(bonus),
                ],
                if (ladder.isNotEmpty) ...[
                  // Players reasonably assume long = hard; in cryptograms it
                  // is the opposite, so say it where the packs are picked.
                  heading(
                    l10n.packsSectionByDifficulty,
                    note: l10n.packsDifficultyHint,
                  ),
                  ...shelf(ladder),
                ],
              ],
            );
          },
        ),
      ),
    );
  }
}

class _Book {
  const _Book({
    required this.pack,
    required this.total,
    required this.solved,
    required this.locked,
  });

  final Pack pack;
  final int total;
  final int solved;
  final bool locked;
}

class _Shelf extends StatelessWidget {
  const _Shelf({required this.books, required this.columns});

  final List<_Book> books;
  final int columns;

  @override
  Widget build(BuildContext context) {
    final palette = Theme.of(context).extension<GamePalette>()!;
    Widget cells(Widget Function(_Book b) build, {bool bottom = false}) => Row(
      crossAxisAlignment: bottom
          ? CrossAxisAlignment.end
          : CrossAxisAlignment.start,
      children: [
        for (var i = 0; i < columns; i++) ...[
          if (i > 0) const SizedBox(width: 14),
          Expanded(
            child: i < books.length ? build(books[i]) : const SizedBox.shrink(),
          ),
        ],
      ],
    );

    return Column(
      children: [
        cells(bottom: true, (b) => _BookButton(book: b)),
        const ShelfBoard(),
        const SizedBox(height: 4),
        cells(
          (b) => ExcludeSemantics(
            child: Text(
              '${b.solved} / ${b.total}',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: palette.textSecondary,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _BookButton extends StatelessWidget {
  const _BookButton({required this.book});

  final _Book book;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final pack = book.pack;
    final title = pack.localizedTitle(l10n);

    void open() => Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) =>
            book.locked ? const PaywallScreen() : PackDetailScreen(pack: pack),
      ),
    );

    return Semantics(
      button: true,
      label:
          '$title, ${pack.localizedTagline(l10n)}, '
          '${book.solved} / ${book.total}',
      onTap: open,
      excludeSemantics: true,
      child: PressableScale(
        child: GestureDetector(
          onTap: open,
          child: Hero(
            tag: 'pack-${pack.id}',
            child: Material(
              type: MaterialType.transparency,
              child: BookCover(
                style: BookStyle.forPack(pack.id),
                title: title,
                progress: book.total == 0 ? 0 : book.solved / book.total,
                locked: book.locked,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
