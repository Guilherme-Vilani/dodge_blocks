import 'dart:async';
import 'dart:io';

import 'package:google_mobile_ads/google_mobile_ads.dart';

class AdManager {
  // Test IDs from Google AdMob docs
  static const String androidAppId = 'ca-app-pub-3940256099942544~3347511713';
  static const String iosAppId = 'ca-app-pub-3940256099942544~1458002511';

  static const String bannerAdUnitIdAndroid =
      'ca-app-pub-3940256099942544/6300978111';
  static const String bannerAdUnitIdIos =
      'ca-app-pub-3940256099942544/2934735716';

  static const String interstitialAdUnitIdAndroid =
      'ca-app-pub-3940256099942544/1033173712';
  static const String interstitialAdUnitIdIos =
      'ca-app-pub-3940256099942544/4411468910';

  static String get bannerUnitId =>
      Platform.isIOS ? bannerAdUnitIdIos : bannerAdUnitIdAndroid;

  static String get interstitialUnitId =>
      Platform.isIOS ? interstitialAdUnitIdIos : interstitialAdUnitIdAndroid;

  static BannerAd createBannerAd({AdSize size = AdSize.banner}) {
    return BannerAd(
      adUnitId: bannerUnitId,
      size: size,
      request: const AdRequest(),
      listener: const BannerAdListener(),
    );
  }

  static Future<InterstitialAd?> loadInterstitial() async {
    final completer = Completer<InterstitialAd?>();
    InterstitialAd.load(
      adUnitId: interstitialUnitId,
      request: const AdRequest(),
      adLoadCallback: InterstitialAdLoadCallback(
        onAdLoaded: (ad) => completer.complete(ad),
        onAdFailedToLoad: (error) => completer.complete(null),
      ),
    );
    return completer.future;
  }
}
