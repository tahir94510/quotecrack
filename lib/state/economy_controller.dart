import 'package:flutter/foundation.dart';

import '../config/app_config.dart';
import '../services/ads/ads_service.dart';
import '../services/purchases/purchase_service.dart';
import '../services/storage_service.dart';

/// Owns hint tokens and the premium flag.
///
/// Listens to [PurchaseService.premiumOwned]; when premium flips on it
/// permanently disables ads and caches the flag locally so the next launch
/// starts ad-free before the store even responds.
class EconomyController extends ChangeNotifier {
  EconomyController({
    required StorageService storage,
    required PurchaseService purchases,
    required AdsService ads,
  }) : _storage = storage,
       _purchases = purchases,
       _ads = ads {
    final saved = storage.readJson(StorageService.economyKey);
    _tokens = saved?['tokens'] as int? ?? AppConfig.startingHintTokens;
    _premium = saved?['premium'] as bool? ?? false;
    _completedCount = saved?['completedCount'] as int? ?? 0;

    _purchases.premiumOwned.addListener(_onPremiumChanged);
    // Pick up a purchase that was already owned before we attached (e.g.
    // the store responded before this controller was constructed).
    _onPremiumChanged();
  }

  final StorageService _storage;
  final PurchaseService _purchases;
  final AdsService _ads;

  int _tokens = AppConfig.startingHintTokens;
  bool _premium = false;
  int _completedCount = 0;

  int get tokens => _tokens;
  bool get premium => _premium;

  /// Lifetime completed-puzzle counter driving interstitial cadence.
  int get completedCount => _completedCount;

  bool get canUseHint => _premium || _tokens > 0;

  void _onPremiumChanged() {
    if (_purchases.premiumOwned.value && !_premium) {
      _premium = true;
      // Persist the entitlement BEFORE the async ad-disable so a crash in the
      // gap can't lose it (which would re-show ads next launch); the cached flag
      // also makes the next startup ad-free before the store even responds.
      _persist();
      _ads.disable();
      notifyListeners();
    }
  }

  /// Spends one token for a reveal. Returns false when broke (and not
  /// premium). Premium never decrements.
  bool spendHintToken() => spendHintTokens(1);

  /// Spends [count] tokens atomically (a word reveal = N targeted letter
  /// reveals, priced identically). All-or-nothing: an unaffordable spend
  /// changes nothing and returns false. Premium never decrements.
  bool spendHintTokens(int count) {
    assert(count >= 1);
    if (_premium) return true;
    if (_tokens < count) return false;
    _tokens -= count;
    _persist();
    notifyListeners();
    return true;
  }

  /// Books a first-time solve: advances the interstitial counter and pays the
  /// hints it earned (see AppConfig). Returns how many, so the result screen
  /// can show them; 0 for Premium, whose hints are unlimited anyway.
  int onPuzzleCompleted({
    bool clean = true,
    bool daily = false,
    bool chapterDone = false,
  }) {
    _completedCount += 1;
    final earned = _premium
        ? 0
        : (clean ? AppConfig.tokensPerCleanSolve : 0) +
              (daily ? AppConfig.tokensPerDaily : 0) +
              (chapterDone ? AppConfig.tokensPerChapter : 0);
    _tokens += earned;
    _persist();
    notifyListeners();
    return earned;
  }

  /// Rewarded-ad payout.
  void grantRewardedTokens() {
    _tokens += AppConfig.tokensPerRewardedAd;
    _persist();
    notifyListeners();
  }

  Future<void> _persist() => _storage.writeJson(StorageService.economyKey, {
    'tokens': _tokens,
    'premium': _premium,
    'completedCount': _completedCount,
  });

  @override
  void dispose() {
    _purchases.premiumOwned.removeListener(_onPremiumChanged);
    super.dispose();
  }
}
