import 'dart:convert';
import 'dart:io';

import 'package:quotecrack/models/quote.dart';
import 'package:quotecrack/services/storage_service.dart';

/// Shared by the local-only preview tests: the shipped catalog and a believable
/// engaged player, so no picture ever shows a hollow first-run screen.
const _locales = ['en', 'tr', 'es', 'de', 'fr', 'it', 'pt'];

/// Full real catalog, so packs/counts look like the shipped game.
List<Quote> loadRealQuotes() {
  final dir = Directory('assets/data/quotes');
  return [
    for (final file in dir.listSync(recursive: true).whereType<File>())
      if (file.path.endsWith('.json'))
        ...(jsonDecode(file.readAsStringSync()) as List<dynamic>).map(
          (e) => Quote.fromJson(e as Map<String, dynamic>),
        ),
  ];
}

String _day(DateTime d) =>
    '${d.year.toString().padLeft(4, '0')}-'
    '${d.month.toString().padLeft(2, '0')}-'
    '${d.day.toString().padLeft(2, '0')}';

/// An engaged, believable profile: a two-digit streak, a healthy heatmap and
/// pack progress — what a happy player's app actually looks like.
Map<String, Map<String, dynamic>> seedFor(List<Quote> catalog) {
  final today = DateTime.now();
  final history = <String, bool>{};
  for (var i = 0; i < 70; i++) {
    final d = today.subtract(Duration(days: i));
    // Miss roughly one day in five, but keep the recent 23 days unbroken so
    // the current streak matches the numbers below.
    history[_day(d)] = i < 23 || d.day % 5 != 0;
  }
  Map<String, dynamic> statsFor(String locale) {
    final ids = catalog
        .where((q) => q.locale == locale)
        .map((q) => q.id)
        .take(47)
        .toList();
    return {
      'totalSolved': ids.length + 80,
      'noHintSolves': 58,
      'bestTimeSeconds': 74,
      'totalTimeSeconds': (ids.length + 80) * 210,
      'hintsUsed': 41,
      'currentStreak': 23,
      'bestStreak': 41,
      'lastDailyDate': _day(today),
      'solvedIds': ids,
      'dailyHistory': history,
    };
  }

  return {
    StorageService.statsByLocaleKey: {
      'byLocale': {for (final l in _locales) l: statsFor(l)},
    },
    StorageService.achievementsKey: {
      'ids': [
        'first_solve', 'solve_10', 'solve_25', 'solve_50', 'solve_100', //
        'streak_3', 'streak_7', 'streak_14', 'no_hints_10', 'no_hints_25',
        'speed_60', 'speed_120', 'daily_10', 'daily_25',
      ],
    },
    StorageService.economyKey: {
      'tokens': 12,
      'premium': false,
      'completedCount': 127,
    },
  };
}
