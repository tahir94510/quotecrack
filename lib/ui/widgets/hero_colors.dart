import 'package:flutter/material.dart';

/// The "bottle-green binding" of the journey: the one deep, saturated surface
/// in the Ink & Gold identity. Used by the level card on Home and by the
/// chapter strip, always with these ink and gold tones on top, so text on it
/// keeps the same (AA-checked, see contrast_test) contrast in every theme.
abstract final class HeroColors {
  static const Color _light = Color(0xFF1F3F38);
  static const Color _dark = Color(0xFF203B35);

  static Color surface(Brightness b) => b == Brightness.dark ? _dark : _light;

  /// A slightly deeper corner for the card's gradient.
  static Color surfaceDeep(Brightness b) =>
      b == Brightness.dark ? const Color(0xFF172B27) : const Color(0xFF16302A);

  static const Color ink = Color(0xFFF6F0E2);
  static const Color inkSoft = Color(0xFFCFD6C9);
  static const Color gold = Color(0xFFE3BE6A);
  static const Color onGold = Color(0xFF1B1A15);

  /// The small letter tiles printed on the card.
  static const Color tile = Color(0xFFF6F0E2);
  static const Color tileInk = Color(0xFF211E1A);
}
