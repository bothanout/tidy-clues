import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';

import 'ad_config.dart';

/// Gentle ad policy:
///  * No ad of any kind until the player has finished the first room.
///  * Interstitial only between rooms, after room 3, at most every 4 minutes.
///  * Rewarded video is always optional (a hint). It is never forced.
class AdService {
  static final AdService instance = AdService._();
  AdService._();

  InterstitialAd? _interstitial;
  RewardedAd? _rewarded;
  bool _initialized = false;
  bool adsAllowed = false;
  DateTime? _lastInterstitial;
  final ValueNotifier<bool> rewardedReady = ValueNotifier<bool>(false);

  Future<void> init() async {
    try {
      final ready = Completer<void>();
      ConsentInformation.instance.requestConsentInfoUpdate(
        ConsentRequestParameters(),
        () async {
          await ConsentForm.loadAndShowConsentFormIfRequired((_) {});
          if (!ready.isCompleted) ready.complete();
        },
        (_) {
          if (!ready.isCompleted) ready.complete();
        },
      );
      await ready.future.timeout(const Duration(seconds: 6), onTimeout: () {});
      await MobileAds.instance.initialize();
      _initialized = true;
    } catch (e) {
      debugPrint('Ads init failed: $e');
    }
  }

  /// Called when the first room has been completed.
  void allowAds() {
    if (adsAllowed) return;
    adsAllowed = true;
    _loadInterstitial();
    _loadRewarded();
  }

  void _loadInterstitial() {
    if (!_initialized) return;
    InterstitialAd.load(
      adUnitId: AdConfig.interstitial,
      request: const AdRequest(),
      adLoadCallback: InterstitialAdLoadCallback(
        onAdLoaded: (ad) => _interstitial = ad,
        onAdFailedToLoad: (e) => debugPrint('Interstitial: ${e.message}'),
      ),
    );
  }

  void _loadRewarded() {
    if (!_initialized) return;
    RewardedAd.load(
      adUnitId: AdConfig.rewarded,
      request: const AdRequest(),
      rewardedAdLoadCallback: RewardedAdLoadCallback(
        onAdLoaded: (ad) {
          _rewarded = ad;
          rewardedReady.value = true;
        },
        onAdFailedToLoad: (e) {
          rewardedReady.value = false;
          debugPrint('Rewarded: ${e.message}');
        },
      ),
    );
  }

  /// Between rooms. [roomsDone] counts completed rooms.
  void maybeShowInterstitial(int roomsDone) {
    if (!adsAllowed || !_initialized || roomsDone < 3) return;
    final now = DateTime.now();
    if (_lastInterstitial != null &&
        now.difference(_lastInterstitial!) < const Duration(minutes: 4)) {
      return;
    }
    final ad = _interstitial;
    if (ad == null) {
      _loadInterstitial();
      return;
    }
    ad.fullScreenContentCallback = FullScreenContentCallback(
      onAdDismissedFullScreenContent: (a) {
        a.dispose();
        _interstitial = null;
        _loadInterstitial();
      },
      onAdFailedToShowFullScreenContent: (a, e) {
        a.dispose();
        _interstitial = null;
        _loadInterstitial();
      },
    );
    _interstitial = null;
    _lastInterstitial = now;
    ad.show();
  }

  /// Optional rewarded video for a hint. Returns true if the hint is granted.
  /// If no ad is available the hint is granted anyway (never punish the player).
  Future<bool> showRewardedHint() async {
    final ad = _rewarded;
    if (!adsAllowed || ad == null) {
      if (adsAllowed) _loadRewarded();
      return true;
    }
    var earned = false;
    final done = Completer<void>();
    ad.fullScreenContentCallback = FullScreenContentCallback(
      onAdDismissedFullScreenContent: (a) {
        a.dispose();
        _rewarded = null;
        rewardedReady.value = false;
        _loadRewarded();
        if (!done.isCompleted) done.complete();
      },
      onAdFailedToShowFullScreenContent: (a, e) {
        a.dispose();
        _rewarded = null;
        rewardedReady.value = false;
        _loadRewarded();
        earned = true;
        if (!done.isCompleted) done.complete();
      },
    );
    _rewarded = null;
    rewardedReady.value = false;
    await ad.show(onUserEarnedReward: (_, __) => earned = true);
    await done.future.timeout(const Duration(minutes: 2), onTimeout: () {});
    return earned;
  }
}
