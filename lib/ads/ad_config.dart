import 'package:flutter/foundation.dart';

/// Real AdMob units are used in release builds only; debug builds use
/// Google's official test units.
class AdConfig {
  static const String _realInterstitial = 'ca-app-pub-9667667164394806/9227127362';
  static const String _realRewarded = 'ca-app-pub-9667667164394806/9429599509';
  static const String _testInterstitial =
      'ca-app-pub-3940256099942544/1033173712';
  static const String _testRewarded = 'ca-app-pub-3940256099942544/5224354917';

  static String get interstitial =>
      kReleaseMode ? _realInterstitial : _testInterstitial;
  static String get rewarded => kReleaseMode ? _realRewarded : _testRewarded;
}
