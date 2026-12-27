import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../engine/journey.dart';
import '../../state/settings_controller.dart';
import '../puzzle_launcher.dart';
import 'home_screen.dart';
import 'puzzle_screen.dart';

/// First launch: no pages to read, the first puzzle simply opens (its coaching
/// lives on the board, see CoachCard).
///
/// Renders nothing itself. It installs Home under the stack and level 1 on top
/// in the same frame, so backing out of the puzzle lands on Home and Home is
/// never seen flashing by on the way in.
class FirstRunScreen extends StatefulWidget {
  const FirstRunScreen({super.key});

  @override
  State<FirstRunScreen> createState() => _FirstRunScreenState();
}

class _FirstRunScreenState extends State<FirstRunScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _begin());
  }

  Future<void> _begin() async {
    if (!mounted) return;
    final locale = Localizations.localeOf(context).languageCode;
    final navigator = Navigator.of(context);
    PuzzleLauncher.start(context, Journey.tutorialQuoteFor(locale), level: 1);
    // Marked done as soon as the puzzle is up: someone who leaves half-way
    // finds the same level waiting on Home instead of being forced back in.
    final marked = context.read<SettingsController>().markOnboardingDone();
    navigator.pushAndRemoveUntil(
      PageRouteBuilder<void>(
        pageBuilder: (_, _, _) => const HomeScreen(),
        transitionDuration: Duration.zero,
        reverseTransitionDuration: Duration.zero,
      ),
      (_) => false,
    );
    navigator.push(
      PageRouteBuilder<void>(
        pageBuilder: (_, _, _) => const PuzzleScreen(),
        transitionDuration: Duration.zero,
        reverseTransitionDuration: const Duration(milliseconds: 200),
        transitionsBuilder: (_, animation, _, child) =>
            FadeTransition(opacity: animation, child: child),
      ),
    );
    await marked;
  }

  @override
  Widget build(BuildContext context) => const Scaffold();
}
