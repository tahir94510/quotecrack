import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';

import '../../models/quote.dart';
import '../theme/app_themes.dart';
import '../theme/book_style.dart';

/// The reward for a solve: the finished quote as a printed page, mounted on the
/// cloth of the book it came from. The same card is what gets shared, so the
/// picture a friend receives is exactly what the player saw.
class QuoteCard extends StatelessWidget {
  const QuoteCard({
    super.key,
    required this.quote,
    required this.style,
    this.boundaryKey,
  });

  final Quote quote;
  final BookStyle style;
  final GlobalKey? boundaryKey;

  static const Color paper = Color(0xFFFBF6E9);
  static const Color ink = Color(0xFF241F18);
  static const Color inkSoft = Color(0xFF6A5F4B);

  /// The card as a PNG, or null if it is not on screen.
  static Future<ui.Image?> capture(GlobalKey key) async {
    final box = key.currentContext?.findRenderObject();
    if (box is! RenderRepaintBoundary) return null;
    return box.toImage(pixelRatio: 1080 / box.size.width);
  }

  @override
  Widget build(BuildContext context) {
    final length = quote.text.length;
    final size = length < 60
        ? 25.0
        : length < 110
        ? 22.0
        : 19.5;
    return RepaintBoundary(
      key: boundaryKey,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(18),
        child: CustomPaint(
          painter: BookCoverPainter(
            style,
            hinge: false,
            frame: false,
            tile: 44,
            strength: .34,
          ),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 18, 16, 10),
            child: Column(
              children: [
                Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: paper,
                    borderRadius: BorderRadius.circular(4),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: .3),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  padding: const EdgeInsets.all(6),
                  child: Container(
                    padding: const EdgeInsets.fromLTRB(16, 26, 16, 22),
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: style.cloth.withValues(alpha: .45),
                        width: .8,
                      ),
                    ),
                    child: Column(
                      children: [
                        Text(
                          quote.quoted,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontFamily: AppThemes.quoteFont,
                            fontSize: size,
                            height: 1.42,
                            color: ink,
                          ),
                        ),
                        const SizedBox(height: 16),
                        Container(
                          width: 36,
                          height: 1.4,
                          color: style.cloth.withValues(alpha: .7),
                        ),
                        const SizedBox(height: 14),
                        Text(
                          quote.author,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontFamily: AppThemes.quoteFont,
                            fontStyle: FontStyle.italic,
                            fontSize: 17,
                            color: ink,
                          ),
                        ),
                        if (quote.source.trim().isNotEmpty)
                          Padding(
                            padding: const EdgeInsets.only(top: 3),
                            child: Text(
                              quote.source,
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                fontSize: 13,
                                color: inkSoft,
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 9),
                Container(
                  padding: const EdgeInsets.fromLTRB(14, 1, 14, 3),
                  decoration: BoxDecoration(
                    color: style.deep,
                    borderRadius: BorderRadius.circular(3),
                  ),
                  child: Text(
                    'Quotecrack',
                    style: TextStyle(
                      fontFamily: AppThemes.quoteFont,
                      fontSize: 14,
                      fontVariations: const [FontVariation('wght', 600)],
                      color: style.foil,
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
