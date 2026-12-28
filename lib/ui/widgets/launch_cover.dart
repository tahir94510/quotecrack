import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// The cover of the book. Android's launch screen shows the mark on
/// bottle-green cloth; the first Flutter frame shows exactly the same picture,
/// and then it lifts off the app underneath.
///
/// One cover for every theme on purpose: the system draws the launch screen
/// before the game can say which theme the player chose, so a cream or dark
/// launch screen was wrong whenever the game and the phone disagreed.
class LaunchCover extends StatefulWidget {
  const LaunchCover({super.key, required this.mark, required this.child});

  /// The launch mark, decoded before the first frame so it can't pop in late.
  /// Null (tests, a failed decode) shows the app straight away.
  final ui.Image? mark;

  final Widget child;

  /// Same as `splash_background` in android/app/src/main/res/values/colors.xml.
  static const Color cloth = Color(0xFF1E4A3F);

  /// Same box as the system's launch icon: 288dp, centred in the window.
  static const double markSize = 288;

  @override
  State<LaunchCover> createState() => _LaunchCoverState();
}

class _LaunchCoverState extends State<LaunchCover>
    with SingleTickerProviderStateMixin {
  late final AnimationController _lift = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 420),
  );
  late bool _covered = widget.mark != null;

  @override
  void initState() {
    super.initState();
    if (!_covered) return;
    // Wait for the app's own first frame to be on screen; starting with it
    // would spend the animation while the home screen is still being built. The
    // time limit is a safety net: a cover that never lifts is a dead app.
    Future.any([
      WidgetsBinding.instance.waitUntilFirstFrameRasterized,
      Future<void>.delayed(const Duration(milliseconds: 600)),
    ]).then((_) async {
      if (!mounted) return;
      if (MediaQuery.disableAnimationsOf(context)) {
        _lift.duration = const Duration(milliseconds: 120);
      }
      await _lift.forward();
      if (mounted) setState(() => _covered = false);
    });
  }

  @override
  void dispose() {
    _lift.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // The child keeps its place in the tree when the cover goes, so nothing
    // underneath is rebuilt from scratch.
    return Stack(
      fit: StackFit.expand,
      textDirection: TextDirection.ltr,
      children: [
        widget.child,
        if (_covered)
          IgnorePointer(
            child: ExcludeSemantics(
              child: FadeTransition(
                opacity: ReverseAnimation(
                  CurvedAnimation(parent: _lift, curve: Curves.easeInOutCubic),
                ),
                child: AnnotatedRegion<SystemUiOverlayStyle>(
                  value: SystemUiOverlayStyle.light.copyWith(
                    statusBarColor: Colors.transparent,
                    systemNavigationBarColor: Colors.transparent,
                    systemNavigationBarContrastEnforced: false,
                  ),
                  child: ColoredBox(
                    color: LaunchCover.cloth,
                    child: Center(
                      child: ScaleTransition(
                        scale: Tween<double>(begin: 1, end: 1.06).animate(
                          CurvedAnimation(
                            parent: _lift,
                            curve: Curves.easeOutCubic,
                          ),
                        ),
                        child: RawImage(
                          image: widget.mark,
                          width: LaunchCover.markSize,
                          height: LaunchCover.markSize,
                          filterQuality: FilterQuality.medium,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}
