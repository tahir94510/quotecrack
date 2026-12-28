/// Central tunables for gameplay, economy, and pacing.
///
/// Everything that defines "how the game feels" lives here so it can be
/// tuned without hunting through the codebase.
abstract final class AppConfig {
  // --- Hint economy ---
  // The rule in one sentence, and the one the hint sheet shows the player:
  // solving on your own earns hints, using them spends them. Paying a token
  // for every solve (the old rule) piled up a balance nobody ever spent.
  /// Tokens a brand-new player starts with. Saved balances are never touched.
  static const int startingHintTokens = 5;

  /// Tokens earned for a puzzle solved without any hint.
  static const int tokensPerCleanSolve = 1;

  /// Extra tokens for the daily puzzle, hints or not: coming back is rewarded.
  static const int tokensPerDaily = 2;

  /// Extra tokens for finishing a chapter of [levelsPerChapter] levels.
  static const int tokensPerChapter = 5;

  /// Tokens granted for watching one rewarded ad.
  static const int tokensPerRewardedAd = 3;

  /// Economy policy: a hint is NEVER granted without a genuinely watched
  /// rewarded ad. The "+N hints" button enables only while a rewarded ad is
  /// loaded ([AdsService.rewardedAvailable]) and greys out otherwise — so an
  /// offline player (ads can't load) sees a disabled button instead of a free
  /// hint, and the rewarded economy is never undercut. Kept as a named,
  /// test-pinned constant so the "no free hints" guarantee stays explicit.
  ///
  /// (Earlier builds allowed `true` as a brief closed-test convenience before
  /// AdMob first served; that fallback path has been removed.)
  static const bool grantHintsWithoutAd = false;

  // --- Starter letters & journey (engine/starter_letters.dart) ---
  /// Share of distinct letters filled in up front when a quote is opened from
  /// a pack, keyed by difficulty name. Expert stays the classic blank board.
  static const Map<String, double> packGivenShare = {
    'beginner': 0.45,
    'casual': 0.35,
    'skilled': 0.25,
    'expert': 0,
  };

  /// The daily always opens with at least this share, whatever its difficulty:
  /// it is one shared puzzle for newcomers and veterans.
  static const double dailyMinGivenShare = 0.30;

  /// Largest share of distinct letters an ordinary journey level leaves open.
  static const double journeyMaxMissing = 0.62;

  /// First level that can be a tougher "challenge" level (then every 5th).
  static const int challengeFrom = 15;

  /// Levels shown as one chapter on the progress strip.
  static const int levelsPerChapter = 10;

  /// A solve whose board opened with more than this share of its letters given
  /// never sets a personal best time: it would beat a real one unfairly.
  static const double bestTimeMaxGivenShare = 0.40;

  // --- Interstitial pacing ---
  /// No interstitial before this many lifetime solves: the first session is
  /// for falling in love with the game, not for ads.
  static const int interstitialMinSolves = 6;

  /// The home banner stays away for the same reason until this many solves.
  static const int homeBannerMinSolves = 3;

  /// The ad SDK (and, where the law requires it, its consent form) starts only
  /// after this many lifetime solves, so the form never covers the very first
  /// puzzle. Ads are never requested before consent is resolved either way.
  static const int adsInitAfterSolves = 2;

  /// Show an interstitial after every N completed puzzles...
  static const int interstitialEveryNSolves = 3;

  /// ...but never more often than this.
  static const Duration interstitialCooldown = Duration(seconds: 120);

  // --- Difficulty score thresholds (0-100), see engine/difficulty.dart ---
  // Set at the dataset's quartiles so each bucket is well stocked; if the
  // dataset changes shape, re-derive (quotes_validation_test enforces it).
  static const double beginnerMax = 48;
  static const double casualMax = 55;
  static const double skilledMax = 62;

  // --- Daily puzzle ---
  /// Day numbering epoch for "Quotecrack #N" share text.
  static final DateTime puzzleEpoch = DateTime(2026, 1, 1);

  // --- Review prompt ---
  /// Ask for a store review once, after this many total solves: the end of the
  /// first chapter, when someone who stayed has something to say.
  static const int reviewPromptAfterSolves = 10;

  // --- Links ---
  static const String listingUrl =
      'https://play.google.com/store/apps/details?id=io.github.tahir94510.quotecrack';

  /// The site that ships from pages/. English sits at its root and every other
  /// language in a folder of its own; the English privacy address is also the
  /// one entered in Play Console, so these paths must never move.
  static const String siteUrl = 'https://tahir94510.github.io/quotecrack/';

  static String _page(String name, String language) =>
      '$siteUrl${language == 'en' ? '' : '$language/'}$name.html';

  static String privacyPolicyUrl(String language) => _page('privacy', language);
  static String termsUrl(String language) => _page('terms', language);

  /// Already public on the privacy page.
  static const String contactEmail = 'tahir94510@gmail.com';

  static const String appName = 'Quotecrack';

  /// Shown in Settings. Kept in lockstep with the versionName in pubspec.yaml
  /// (version_parity_test.dart fails the build if the two ever drift), so the
  /// Settings screen can never advertise a stale version after a release.
  static const String appVersion = '2.16.0';

  /// Monotonic content revision. Bump by 1 whenever a batch of new packs or
  /// achievements ships; items tagged above the previously-noticed revision
  /// wear a "NEW" badge for [newBadgeWindow] after the update is first
  /// launched, then normalize automatically — time-based for every player,
  /// independent of which screens they open. (1 = launch content, 2 = the
  /// v1.1.5 achievement batch, 3 = the v2.15.0 quote batch — ~375 new
  /// public-domain quotes across all 7 languages, the `expanded2.json` files.)
  static const int contentVersion = 3;

  /// How long freshly-shipped content wears its "NEW" badge before it
  /// auto-normalizes. Two weeks matches the store's own "new" discovery
  /// rhythm: long enough that weekend-only players still catch it, short
  /// enough that the badge keeps meaning something.
  static const Duration newBadgeWindow = Duration(days: 14);
}
