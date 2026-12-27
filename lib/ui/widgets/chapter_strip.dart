import 'package:flutter/material.dart';

import '../../config/app_config.dart';
import '../../engine/starter_letters.dart';

/// Ten dots for the ten levels of the current chapter: solved ones filled, the
/// current one ringed, challenge levels drawn as diamonds.
class ChapterStrip extends StatelessWidget {
  const ChapterStrip({
    super.key,
    required this.level,
    required this.doneColor,
    required this.idleColor,
    required this.lineColor,
  });

  /// The level the player is about to play.
  final int level;
  final Color doneColor;
  final Color idleColor;
  final Color lineColor;

  static int chapterOf(int level) =>
      (level - 1) ~/ AppConfig.levelsPerChapter + 1;

  @override
  Widget build(BuildContext context) {
    const count = AppConfig.levelsPerChapter;
    final first = (chapterOf(level) - 1) * count + 1;
    final done = level - first; // levels of this chapter already behind us
    return Semantics(
      label: '$done / $count',
      child: ExcludeSemantics(
        child: SizedBox(
          height: 18,
          child: Stack(
            alignment: Alignment.center,
            children: [
              Positioned.fill(
                left: 6,
                right: 6,
                child: Center(
                  child: LayoutBuilder(
                    builder: (context, c) => Stack(
                      children: [
                        Container(height: 2, color: lineColor),
                        Container(
                          height: 2,
                          width: c.maxWidth * done / (count - 1),
                          color: doneColor,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [for (var i = 0; i < count; i++) _dot(first + i)],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _dot(int n) {
    final isDone = n < level;
    final isCurrent = n == level;
    final size = isCurrent ? 16.0 : 11.0;
    final dot = Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: isDone ? doneColor : idleColor,
        borderRadius: BorderRadius.circular(
          StarterLetters.isChallengeLevel(n) ? 3 : size,
        ),
        border: isCurrent ? Border.all(color: doneColor, width: 3) : null,
      ),
    );
    return SizedBox(
      width: 16,
      child: Center(
        child: StarterLetters.isChallengeLevel(n)
            ? Transform.rotate(angle: 0.785398, child: dot)
            : dot,
      ),
    );
  }
}
