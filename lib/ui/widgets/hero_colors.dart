import 'package:flutter/material.dart';

/// Ink and foil printed on the level card. The cloth underneath comes from
/// BookStyle.forChapter; contrast_test checks these tones against every one.
abstract final class HeroColors {
  static const Color ink = Color(0xFFF6F0E2);
  static const Color inkSoft = Color(0xFFCFD6C9);
  static const Color gold = Color(0xFFE3BE6A);
  static const Color onGold = Color(0xFF1B1A15);

  /// The small letter tiles printed on the card.
  static const Color tile = Color(0xFFF6F0E2);
  static const Color tileInk = Color(0xFF211E1A);
}
