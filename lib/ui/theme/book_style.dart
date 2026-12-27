import 'dart:math' as math;

import 'package:flutter/material.dart';

/// The binding of a puzzle pack: every pack is a cloth-bound book with its own
/// colour, its own foil and its own stamped ornament. The same bindings dress
/// the journey, one per chapter, so moving on always looks like opening the
/// next volume.
@immutable
class BookStyle {
  const BookStyle(this.cloth, this.deep, this.foil, this.ornament);

  /// Cover colour, and the darker tone at the hinge.
  final Color cloth;
  final Color deep;

  /// Stamping colour: title, frame, ornament.
  final Color foil;
  final Ornament ornament;

  static const _gold = Color(0xFFE8C77A);
  static const _bone = Color(0xFFF3E7CC);

  static const Map<String, BookStyle> _byPack = {
    'beginner': BookStyle(
      Color(0xFF3F6B4C),
      Color(0xFF2B4B35),
      _bone,
      Ornament.sprig,
    ),
    'casual': BookStyle(
      Color(0xFF7A4A33),
      Color(0xFF553222),
      _bone,
      Ornament.steam,
    ),
    'skilled': BookStyle(
      Color(0xFF2C4A72),
      Color(0xFF1D3351),
      _gold,
      Ornament.compass,
    ),
    'expert': BookStyle(
      Color(0xFF7B2B30),
      Color(0xFF561C21),
      _gold,
      Ornament.flame,
    ),
    'shortsweet': BookStyle(
      Color(0xFF9A4B6B),
      Color(0xFF6E3249),
      _bone,
      Ornament.petals,
    ),
    'proverbs': BookStyle(
      Color(0xFF9C4A24),
      Color(0xFF6E3218),
      _bone,
      Ornament.kilim,
    ),
    'wisdom': BookStyle(
      Color(0xFF3E3A6B),
      Color(0xFF2A274C),
      _gold,
      Ornament.stars,
    ),
    'wit': BookStyle(
      Color(0xFF1E6A73),
      Color(0xFF134A51),
      _bone,
      Ornament.motley,
    ),
    'literature': BookStyle(
      Color(0xFF1F4A3F),
      Color(0xFF14322B),
      _gold,
      Ornament.fleuron,
    ),
    'classics': BookStyle(
      Color(0xFF23242B),
      Color(0xFF15161B),
      _gold,
      Ornament.laurel,
    ),
    'inspire': BookStyle(
      Color(0xFF8C2F45),
      Color(0xFF621F30),
      _gold,
      Ornament.hearts,
    ),
  };

  static BookStyle forPack(String id) => _byPack[id] ?? _byPack['literature']!;

  /// The journey starts in the house green and then walks the shelf.
  static const List<String> _chapters = [
    'literature',
    'skilled',
    'proverbs',
    'wisdom',
    'beginner',
    'expert',
    'wit',
    'casual',
    'shortsweet',
    'classics',
  ];

  static BookStyle forChapter(int chapter) =>
      _byPack[_chapters[(chapter - 1) % _chapters.length]]!;
}

enum Ornament {
  sprig,
  steam,
  compass,
  flame,
  petals,
  kilim,
  stars,
  motley,
  fleuron,
  laurel,
  hearts,
}

/// Paints the cloth, the hinge, the stamped frame and the ornament field.
/// All ornaments are drawn from scratch as line work, the way a binder's brass
/// would press them, so they stay crisp at any size.
class BookCoverPainter extends CustomPainter {
  const BookCoverPainter(
    this.style, {
    this.hinge = true,
    this.frame = true,
    this.tile = 34,
    this.strength = .30,
  });

  final BookStyle style;
  final bool hinge;
  final bool frame;

  /// Size of one ornament repeat.
  final double tile;

  /// How strongly the ornament field shows against the cloth.
  final double strength;

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    canvas.drawRect(
      rect,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [style.cloth, Color.lerp(style.cloth, style.deep, .75)!],
        ).createShader(rect),
    );

    canvas.save();
    canvas.clipRect(rect);
    final line = Paint()
      ..color = style.foil.withValues(alpha: strength)
      ..style = PaintingStyle.stroke
      ..strokeWidth = tile * .042
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    final cols = (size.width / tile).ceil() + 1;
    final rows = (size.height / tile).ceil() + 1;
    final ox = (size.width - (cols - 1) * tile) / 2;
    for (var r = 0; r < rows; r++) {
      for (var c = 0; c < cols; c++) {
        canvas.save();
        canvas.translate(
          ox + c * tile + (r.isOdd ? tile / 2 : 0),
          r * tile * .92,
        );
        canvas.scale(tile);
        // Stroke width was set in pixels; undo the scale for it.
        _stamp(
          canvas,
          Paint()
            ..color = line.color
            ..style = line.style
            ..strokeWidth = .042
            ..strokeCap = line.strokeCap
            ..strokeJoin = line.strokeJoin,
        );
        canvas.restore();
      }
    }
    canvas.restore();

    if (hinge) {
      final w = size.width * .055;
      canvas.drawRect(
        Rect.fromLTWH(0, 0, w, size.height),
        Paint()..color = style.deep.withValues(alpha: .75),
      );
      canvas.drawRect(
        Rect.fromLTWH(w, 0, 1.2, size.height),
        Paint()..color = Colors.black.withValues(alpha: .28),
      );
      canvas.drawRect(
        Rect.fromLTWH(w + 1.2, 0, 1, size.height),
        Paint()..color = Colors.white.withValues(alpha: .10),
      );
    }
    if (frame) {
      final left = hinge ? size.width * .055 + 6 : 6.0;
      final outer = Rect.fromLTRB(left, 6, size.width - 6, size.height - 6);
      final foil = Paint()
        ..color = style.foil.withValues(alpha: .85)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.3;
      canvas.drawRRect(
        RRect.fromRectAndRadius(outer, const Radius.circular(3)),
        foil,
      );
      canvas.drawRRect(
        RRect.fromRectAndRadius(outer.deflate(3), const Radius.circular(2)),
        foil
          ..strokeWidth = .6
          ..color = style.foil.withValues(alpha: .6),
      );
    }
  }

  /// One ornament inside a unit square centred on the origin.
  void _stamp(Canvas c, Paint p) {
    switch (style.ornament) {
      case Ornament.sprig:
        c.drawPath(
          Path()
            ..moveTo(0, .34)
            ..quadraticBezierTo(-.04, 0, 0, -.34),
          p,
        );
        for (final (y, s) in [(.16, 1.0), (-.04, -1.0), (-.2, 1.0)]) {
          c.drawPath(
            Path()
              ..moveTo(0, y)
              ..quadraticBezierTo(.05 * s, y - .16, .24 * s, y - .16)
              ..quadraticBezierTo(.2 * s, y + .02, 0, y),
            p,
          );
        }
      case Ornament.steam:
        for (final dx in [-.18, 0.0, .18]) {
          c.drawPath(
            Path()
              ..moveTo(dx, .3)
              ..cubicTo(dx + .16, .12, dx - .16, -.06, dx, -.3),
            p,
          );
        }
      case Ornament.compass:
        c.drawCircle(Offset.zero, .3, p);
        final star = Path();
        for (var i = 0; i < 8; i++) {
          final r = i.isEven ? .3 : .09;
          final a = i * math.pi / 4 - math.pi / 2;
          final o = Offset(math.cos(a) * r, math.sin(a) * r);
          i == 0 ? star.moveTo(o.dx, o.dy) : star.lineTo(o.dx, o.dy);
        }
        c.drawPath(star..close(), p);
      case Ornament.flame:
        c.drawPath(
          Path()
            ..moveTo(0, .32)
            ..cubicTo(-.3, .3, -.28, .02, -.08, -.1)
            ..cubicTo(-.06, -.2, -.04, -.26, .04, -.36)
            ..cubicTo(.05, -.16, .28, -.04, .22, .16)
            ..cubicTo(.19, .27, .1, .32, 0, .32),
          p,
        );
        c.drawPath(
          Path()
            ..moveTo(0, .32)
            ..cubicTo(-.12, .24, -.06, .1, .03, .02)
            ..cubicTo(.12, .12, .12, .26, 0, .32),
          p,
        );
      case Ornament.petals:
        for (var i = 0; i < 6; i++) {
          c.save();
          c.rotate(i * math.pi / 3);
          c.drawPath(
            Path()
              ..moveTo(0, -.05)
              ..quadraticBezierTo(-.13, -.2, 0, -.32)
              ..quadraticBezierTo(.13, -.2, 0, -.05),
            p,
          );
          c.restore();
        }
      case Ornament.kilim:
        // Stepped diamond with rams' horns, a common flat-weave motif.
        c.drawPath(
          Path()
            ..moveTo(0, -.36)
            ..lineTo(.12, -.36 + .12)
            ..lineTo(.12, -.12)
            ..lineTo(.24, -.12)
            ..lineTo(.36, 0)
            ..lineTo(.24, .12)
            ..lineTo(.12, .12)
            ..lineTo(.12, .24)
            ..lineTo(0, .36)
            ..lineTo(-.12, .24)
            ..lineTo(-.12, .12)
            ..lineTo(-.24, .12)
            ..lineTo(-.36, 0)
            ..lineTo(-.24, -.12)
            ..lineTo(-.12, -.12)
            ..lineTo(-.12, -.24)
            ..close(),
          p,
        );
        c.drawRect(
          Rect.fromCenter(center: Offset.zero, width: .1, height: .1),
          p,
        );
      case Ornament.stars:
        void star(Offset at, double r) {
          final path = Path();
          for (var i = 0; i < 8; i++) {
            final q = i.isEven ? r : r * .28;
            final a = i * math.pi / 4;
            final o = at + Offset(math.cos(a) * q, math.sin(a) * q);
            i == 0 ? path.moveTo(o.dx, o.dy) : path.lineTo(o.dx, o.dy);
          }
          c.drawPath(path..close(), p);
        }

        star(const Offset(-.08, -.04), .24);
        star(const Offset(.24, .22), .09);
        c.drawCircle(const Offset(.22, -.24), .022, p);
      case Ornament.motley:
        // Harlequin lattice with a bell at every crossing.
        c.drawPath(
          Path()
            ..moveTo(0, -.46)
            ..lineTo(.25, 0)
            ..lineTo(0, .46)
            ..lineTo(-.25, 0)
            ..close(),
          p,
        );
        c.drawPath(
          Path()
            ..moveTo(0, -.24)
            ..lineTo(.13, 0)
            ..lineTo(0, .24)
            ..lineTo(-.13, 0)
            ..close(),
          p,
        );
        c.drawCircle(const Offset(.5, 0), .06, p);
      case Ornament.fleuron:
        for (final s in [1.0, -1.0]) {
          c.drawPath(
            Path()
              ..moveTo(0, .3)
              ..cubicTo(.3 * s, .22, .36 * s, -.06, .18 * s, -.12)
              ..cubicTo(.06 * s, -.15, .04 * s, .02, .15 * s, .03),
            p,
          );
        }
        c.drawPath(
          Path()
            ..moveTo(0, .3)
            ..lineTo(0, -.08)
            ..quadraticBezierTo(-.1, -.2, 0, -.36)
            ..quadraticBezierTo(.1, -.2, 0, -.08),
          p,
        );
      case Ornament.laurel:
        for (final s in [1.0, -1.0]) {
          c.drawPath(
            Path()
              ..moveTo(0, .34)
              ..cubicTo(.2 * s, .3, .32 * s, .08, .2 * s, -.26),
            p,
          );
          // Pointed leaves in pairs along the stem, tips up and outwards.
          for (final (x, y, a) in [
            (.1, .3, 1.15),
            (.2, .18, .8),
            (.25, .04, .45),
            (.25, -.1, .15),
          ]) {
            for (final side in [1.0, -1.0]) {
              c.save();
              c.translate(x * s, y);
              c.rotate((a + side * .62) * s);
              c.drawPath(
                Path()
                  ..quadraticBezierTo(.075, -.08, 0, -.19)
                  ..quadraticBezierTo(-.075, -.08, 0, 0),
                p,
              );
              c.restore();
            }
          }
          c.drawPath(
            Path()
              ..moveTo(.2 * s, -.26)
              ..quadraticBezierTo(.27 * s, -.34, .17 * s, -.42)
              ..quadraticBezierTo(.12 * s, -.34, .2 * s, -.26),
            p,
          );
        }
      case Ornament.hearts:
        c.drawPath(
          Path()
            ..moveTo(0, .28)
            ..cubicTo(-.42, .0, -.26, -.32, 0, -.12)
            ..cubicTo(.26, -.32, .42, .0, 0, .28),
          p,
        );
        c.drawPath(
          Path()
            ..moveTo(0, .13)
            ..cubicTo(-.2, -.02, -.13, -.16, 0, -.05)
            ..cubicTo(.13, -.16, .2, -.02, 0, .13),
          p,
        );
    }
  }

  @override
  bool shouldRepaint(BookCoverPainter old) =>
      old.style != style ||
      old.hinge != hinge ||
      old.frame != frame ||
      old.tile != tile ||
      old.strength != strength;
}
