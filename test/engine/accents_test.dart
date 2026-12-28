import 'package:flutter_test/flutter_test.dart';
import 'package:quotecrack/engine/alphabet.dart';

import '../preview/preview_support.dart';

void main() {
  test('accents stay on, punctuation is plain, ligatures open up', () {
    expect(Alphabets.pt.accented('Quem não arrisca…'), 'QUEM NÃO ARRISCA...');
    expect(Alphabets.fr.accented('L’œuvre, déjà'), "L'OEUVRE, DÉJÀ");
    expect(Alphabets.es.accented('¿Qué?'), '¿QUÉ?');
    expect(Alphabets.tr.accented('iğne ılık'), 'İĞNE ILIK');
  });

  test('every shipped quote lines up letter for letter', () {
    for (final q in loadRealQuotes()) {
      expect(q.accentedText.length, q.normalizedText.length, reason: q.id);
      for (var i = 0; i < q.normalizedText.length; i++) {
        final a = q.accentedText[i];
        expect(q.alphabet.folds[a] ?? a, q.normalizedText[i], reason: q.id);
      }
    }
  });
}
