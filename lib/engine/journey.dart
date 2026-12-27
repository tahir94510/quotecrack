/// The journey: the single, endless line of levels a player walks from Home.
///
/// Level 1 is a tiny tutorial quote, levels 2 to 30 are hand-ordered
/// ([journeyOpening]) and everything after that is the rest of the free pool,
/// arranged so quotes slowly get longer. The player's position is a plain
/// counter (ProgressController.levelFor) and the next puzzle is simply the first
/// quote of this order that is not solved yet, so adding or removing quotes in
/// an update never moves anybody backwards.
library;

import '../models/quote.dart';
import 'deterministic_rng.dart';
import 'journey_opening.dart';

abstract final class Journey {
  /// The first puzzle, one per language. These are chosen for *repeated
  /// words* ("there is a", "damlaya", "va… va… va"), not brevity: repetition
  /// gives the footholds that make a solve feel easy.
  static final Map<String, Quote> _tutorialQuotes = {
    'en': Quote(
      id: 'tutorial-en',
      text: 'Where there is a will, there is a way.',
      author: 'English proverb',
      source: 'Traditional',
      category: 'wisdom',
    ),
    'tr': Quote(
      id: 'tutorial-tr',
      text: 'Damlaya damlaya göl olur.',
      author: 'Türk atasözü',
      source: 'Geleneksel',
      category: 'turkish',
      locale: 'tr',
    ),
    'es': Quote(
      id: 'tutorial-es',
      text: 'Poco a poco se anda lejos.',
      author: 'Refrán español',
      source: 'Tradicional',
      category: 'spanish',
      locale: 'es',
    ),
    'de': Quote(
      id: 'tutorial-de',
      text: 'Ende gut, alles gut.',
      author: 'Deutsches Sprichwort',
      source: 'Überliefert',
      category: 'german',
      locale: 'de',
    ),
    'fr': Quote(
      id: 'tutorial-fr',
      text: "Petit à petit, l'oiseau fait son nid.",
      author: 'Proverbe français',
      source: 'Traditionnel',
      category: 'french',
      locale: 'fr',
    ),
    'it': Quote(
      id: 'tutorial-it',
      text: 'Chi va piano, va sano e va lontano.',
      author: 'Proverbio italiano',
      source: 'Tradizionale',
      category: 'italian',
      locale: 'it',
    ),
    'pt': Quote(
      id: 'tutorial-pt',
      text: 'Quem não arrisca, não petisca.',
      author: 'Provérbio português',
      source: 'Tradicional',
      category: 'portuguese',
      locale: 'pt',
    ),
  };

  /// The first puzzle for [locale], falling back to English.
  static Quote tutorialQuoteFor(String locale) =>
      _tutorialQuotes[locale] ?? _tutorialQuotes['en']!;

  /// The full level order for [locale], built from its [freePool].
  static List<Quote> order(String locale, List<Quote> freePool) {
    final byId = {for (final q in freePool) q.id: q};
    final opening = <Quote>[
      for (final id in journeyOpening[locale] ?? const <String>[])
        if (byId.containsKey(id)) byId.remove(id)!,
    ];
    final rest = byId.values.toList()
      ..sort((a, b) {
        final byLength = a.letterCount.compareTo(b.letterCount);
        return byLength != 0 ? byLength : a.id.compareTo(b.id);
      });
    // Shuffle inside small bands of similar length: the ramp stays, but two
    // sayings on the same theme (sorted ids) don't follow each other.
    const band = 24;
    for (var start = 0; start < rest.length; start += band) {
      final end = start + band > rest.length ? rest.length : start + band;
      final slice = rest.sublist(start, end)
        ..sort((a, b) {
          final h = stableStringHash(a.id).compareTo(stableStringHash(b.id));
          return h != 0 ? h : a.id.compareTo(b.id);
        });
      rest.setRange(start, end, slice);
    }
    return List.unmodifiable([tutorialQuoteFor(locale), ...opening, ...rest]);
  }
}
