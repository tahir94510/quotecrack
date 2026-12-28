/// When to ask for a full-screen ad again, kept plugin-free so it can be tested.
///
/// A failed load used to end ads for the whole session: the "watch a video"
/// button stayed grey until the app was restarted. Now the load is tried again
/// a few times, further apart each time, and never in a loop.
class AdRetry {
  static const List<Duration> _waits = [
    Duration(seconds: 30),
    Duration(minutes: 2),
    Duration(minutes: 5),
  ];

  /// Google drops a preloaded ad after an hour; a stale one fails to show.
  static const Duration maxAge = Duration(minutes: 55);

  int _failures = 0;

  /// The wait before the next try, or null once this session has tried enough.
  Duration? nextWait() =>
      _failures < _waits.length ? _waits[_failures++] : null;

  void reset() => _failures = 0;

  static bool isStale(DateTime? loadedAt, DateTime now) =>
      loadedAt != null && now.difference(loadedAt) >= maxAge;
}
