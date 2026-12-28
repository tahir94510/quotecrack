import 'package:flutter_test/flutter_test.dart';
import 'package:quotecrack/services/ads/ad_retry.dart';

void main() {
  test('retries further apart each time, then stops', () {
    final retry = AdRetry();
    final waits = [for (var i = 0; i < 3; i++) retry.nextWait()!];
    expect(waits[1], greaterThan(waits[0]));
    expect(waits[2], greaterThan(waits[1]));
    expect(retry.nextWait(), isNull);
    retry.reset();
    expect(retry.nextWait(), waits.first);
  });

  test('an ad older than its hour is not shown', () {
    final loaded = DateTime(2027, 1, 1, 12);
    expect(AdRetry.isStale(null, loaded), isFalse);
    expect(
      AdRetry.isStale(loaded, loaded.add(const Duration(minutes: 54))),
      isFalse,
    );
    expect(
      AdRetry.isStale(loaded, loaded.add(const Duration(minutes: 56))),
      isTrue,
    );
  });
}
