import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../theme/app_themes.dart';
import '../theme/book_style.dart';

/// A pack as a real book: cloth, foil frame, stamped ornament and a title
/// plate. A ribbon marks a book in progress, a lock seal a Premium one.
class BookCover extends StatelessWidget {
  const BookCover({
    super.key,
    required this.style,
    required this.title,
    this.progress = 0,
    this.locked = false,
  });

  final BookStyle style;
  final String title;

  /// 0..1; the ribbon hangs lower the further the player has read.
  final double progress;
  final bool locked;

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 2 / 2.9,
      child: LayoutBuilder(
        builder: (context, c) {
          final w = c.maxWidth;
          final h = c.maxHeight;
          // The longest word decides the size: a title may wrap between words
          // but is never broken inside one, in any language.
          final longest = title
              .split(RegExp(r'\s+'))
              .fold<int>(1, (m, s) => math.max(m, s.characters.length));
          final plateWidth = w * .74;
          final fontSize = math.min(w * .135, (plateWidth - 8) / longest / .56);
          return MediaQuery.withNoTextScaling(
            child: DecoratedBox(
              decoration: BoxDecoration(
                borderRadius: const BorderRadius.horizontal(
                  left: Radius.circular(4),
                  right: Radius.circular(8),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: .26),
                    blurRadius: 9,
                    offset: const Offset(2, 5),
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: const BorderRadius.horizontal(
                  left: Radius.circular(4),
                  right: Radius.circular(8),
                ),
                child: Stack(
                  children: [
                    Positioned.fill(
                      child: RepaintBoundary(
                        child: CustomPaint(
                          painter: BookCoverPainter(style, tile: w * .27),
                        ),
                      ),
                    ),
                    Positioned(
                      left: w * .055,
                      right: 0,
                      top: h * .2,
                      child: Center(
                        child: Container(
                          width: plateWidth,
                          padding: EdgeInsets.symmetric(
                            horizontal: 4,
                            vertical: h * .05,
                          ),
                          decoration: BoxDecoration(
                            color: style.deep,
                            border: Border.all(
                              color: style.foil.withValues(alpha: .9),
                            ),
                          ),
                          child: Text(
                            title,
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontFamily: AppThemes.quoteFont,
                              fontVariations: const [
                                FontVariation('wght', 600),
                              ],
                              fontSize: fontSize,
                              height: 1.18,
                              color: style.foil,
                            ),
                          ),
                        ),
                      ),
                    ),
                    if (progress > 0 && !locked)
                      Positioned(
                        right: w * .13,
                        top: 0,
                        child: CustomPaint(
                          size: Size(w * .1, h * (.16 + .74 * progress)),
                          painter: const _RibbonPainter(),
                        ),
                      ),
                    if (locked)
                      Positioned(
                        left: w * .055,
                        right: 0,
                        bottom: h * .1,
                        child: Center(
                          child: Container(
                            width: w * .24,
                            height: w * .24,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: style.foil,
                            ),
                            child: Icon(
                              Icons.lock_rounded,
                              size: w * .14,
                              color: style.deep,
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

/// A silk bookmark with a swallowtail end.
class _RibbonPainter extends CustomPainter {
  const _RibbonPainter();

  @override
  void paint(Canvas canvas, Size s) {
    final path = Path()
      ..lineTo(s.width, 0)
      ..lineTo(s.width, s.height)
      ..lineTo(s.width / 2, s.height - s.width * .55)
      ..lineTo(0, s.height)
      ..close();
    canvas.drawShadow(path, Colors.black, 2, false);
    canvas.drawPath(path, Paint()..color = const Color(0xFFD9483B));
    canvas.drawRect(
      Rect.fromLTWH(s.width * .16, 0, s.width * .12, s.height * .9),
      Paint()..color = Colors.white.withValues(alpha: .18),
    );
  }

  @override
  bool shouldRepaint(_RibbonPainter old) => false;
}

/// The board a row of books stands on.
class ShelfBoard extends StatelessWidget {
  const ShelfBoard({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    final top = dark ? const Color(0xFF4A3B2A) : const Color(0xFFC9AE85);
    final front = dark ? const Color(0xFF33291D) : const Color(0xFFAD8F64);
    return SizedBox(
      height: 12,
      child: Column(
        children: [
          Container(height: 4, color: top),
          Container(
            height: 6,
            decoration: BoxDecoration(
              color: front,
              borderRadius: const BorderRadius.vertical(
                bottom: Radius.circular(2),
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: .18),
                  blurRadius: 5,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
