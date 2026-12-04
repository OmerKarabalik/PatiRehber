import 'dart:async';
import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import '../localization/app_language.dart';
import '../models/global_state.dart';

class AdService {
  static bool _isInitialized = false;

  // Rewarded Ad state (Android: RewardedAd, iOS: RewardedInterstitialAd)
  static RewardedAd? _rewardedAd;
  static RewardedInterstitialAd? _rewardedInterstitialAd;
  static bool _isRewardedLoading = false;

  // Interstitial Ad state
  static InterstitialAd? _interstitialAd;
  static bool _isInterstitialLoading = false;

  // Smart Anti-Annoyance Frequency Capping
  static int _completedActionCount = 0;
  static const int actionThreshold = 2; // 2 işlemde bir (aşı, randevu vb.)
  static int _transitionCount = 0;
  static const int transitionThreshold = 3; // 3 sayfa geçişinde bir
  static DateTime? _lastInterstitialShownTime;
  static const Duration cooldownDuration = Duration(seconds: 90); // İki tam ekran reklam arası en az 90 sn

  // --- REKLAM BİRİM KODLARI (AD UNIT IDS) ---
  // Android App ID: ca-app-pub-5160530830178108~7553810435
  // iOS App ID: ca-app-pub-5160530830178108~8435098526
  static String get rewardedAdUnitId {
    if (kIsWeb) return '';
    if (Platform.isAndroid) {
      // PDF Odullu Reklam
      return 'ca-app-pub-5160530830178108/3562806563';
    } else if (Platform.isIOS) {
      // PatiRehber iOS Odullu (Rewarded Interstitial)
      return 'ca-app-pub-5160530830178108/3905660724';
    }
    return '';
  }

  static String get interstitialAdUnitId {
    if (kIsWeb) return '';
    if (Platform.isAndroid) {
      // PatiRehber Akilli Gecis
      return 'ca-app-pub-5160530830178108/2956301902';
    } else if (Platform.isIOS) {
      // PatiRehber iOS Gecis
      return 'ca-app-pub-5160530830178108/4971330386';
    }
    return '';
  }

  static String get bannerAdUnitId {
    if (kIsWeb) return '';
    if (Platform.isAndroid) {
      // PatiRehber Alt Banner
      return 'ca-app-pub-5160530830178108/4998257294';
    } else if (Platform.isIOS) {
      // PatiRehber iOS Banner
      return 'ca-app-pub-5160530830178108/5410314086';
    }
    return '';
  }

  /// Initializes the Google Mobile Ads SDK
  static Future<void> initialize() async {
    if (_isInitialized) return;
    try {
      await MobileAds.instance.initialize();
      _isInitialized = true;
      debugPrint('AdMob SDK Başarıyla Başlatıldı.');
      loadRewardedAd();
      loadInterstitialAd();
    } catch (e) {
      debugPrint('AdMob Başlatma Hatası: $e');
    }
  }

  // ==========================================
  // 1. ÖDÜLLÜ REKLAM (REWARDED AD)
  // ==========================================

  /// Pre-loads a rewarded ad in the background
  static void loadRewardedAd() {
    if (kIsWeb || _isRewardedLoading || _rewardedAd != null || _rewardedInterstitialAd != null) return;
    final adUnitId = rewardedAdUnitId;
    if (adUnitId.isEmpty) return;

    _isRewardedLoading = true;
    if (Platform.isIOS) {
      RewardedInterstitialAd.load(
        adUnitId: adUnitId,
        request: const AdRequest(),
        rewardedInterstitialAdLoadCallback: RewardedInterstitialAdLoadCallback(
          onAdLoaded: (ad) {
            _rewardedInterstitialAd = ad;
            _isRewardedLoading = false;
            debugPrint('AdMob: iOS Ödüllü Geçiş Reklamı Hazır.');
          },
          onAdFailedToLoad: (error) {
            _rewardedInterstitialAd = null;
            _isRewardedLoading = false;
            debugPrint('AdMob: iOS Ödüllü Geçiş Reklamı Yüklenemedi: $error');
          },
        ),
      );
      return;
    }

    RewardedAd.load(
      adUnitId: adUnitId,
      request: const AdRequest(),
      rewardedAdLoadCallback: RewardedAdLoadCallback(
        onAdLoaded: (ad) {
          _rewardedAd = ad;
          _isRewardedLoading = false;
          debugPrint('AdMob: Ödüllü Reklam Hazır.');
        },
        onAdFailedToLoad: (error) {
          _rewardedAd = null;
          _isRewardedLoading = false;
          debugPrint('AdMob: Ödüllü Reklam Yüklenemedi: $error');
        },
      ),
    );
  }

  /// Displays the rewarded ad and triggers [onUserEarnedReward] only after the user watches the ad.
  /// If no ad is preloaded yet, shows a brief loading dialog and loads one on demand.
  static Future<void> showRewardedAd({
    required BuildContext context,
    required VoidCallback onUserEarnedReward,
    VoidCallback? onAdDismissed,
  }) async {
    if (kIsWeb) {
      onUserEarnedReward();
      return;
    }

    if (Platform.isIOS) {
      if (_rewardedInterstitialAd == null) {
        final loaded = await _loadRewardedWithDialog(context);
        if (!loaded || _rewardedInterstitialAd == null) {
          if (context.mounted) {
            _showAdUnavailableSnackBar(context);
          }
          return;
        }
      }

      final ad = _rewardedInterstitialAd!;
      _rewardedInterstitialAd = null;
      bool rewardGranted = false;

      ad.fullScreenContentCallback = FullScreenContentCallback(
        onAdDismissedFullScreenContent: (ad) {
          ad.dispose();
          loadRewardedAd();
          if (rewardGranted) {
            onUserEarnedReward();
          }
          onAdDismissed?.call();
        },
        onAdFailedToShowFullScreenContent: (ad, error) {
          ad.dispose();
          loadRewardedAd();
          if (context.mounted) {
            _showAdUnavailableSnackBar(context);
          }
        },
      );

      ad.show(
        onUserEarnedReward: (AdWithoutView ad, RewardItem reward) {
          debugPrint('AdMob: iOS ödülü kazandı: ${reward.amount} ${reward.type}');
          rewardGranted = true;
        },
      );
      return;
    }

    if (_rewardedAd == null) {
      final loaded = await _loadRewardedWithDialog(context);
      if (!loaded || _rewardedAd == null) {
        if (context.mounted) {
          _showAdUnavailableSnackBar(context);
        }
        return;
      }
    }

    final ad = _rewardedAd!;
    _rewardedAd = null;
    bool rewardGranted = false;

    ad.fullScreenContentCallback = FullScreenContentCallback(
      onAdDismissedFullScreenContent: (ad) {
        ad.dispose();
        loadRewardedAd();
        if (rewardGranted) {
          onUserEarnedReward();
        }
        onAdDismissed?.call();
      },
      onAdFailedToShowFullScreenContent: (ad, error) {
        ad.dispose();
        loadRewardedAd();
        if (context.mounted) {
          _showAdUnavailableSnackBar(context);
        }
      },
    );

    ad.show(
      onUserEarnedReward: (AdWithoutView ad, RewardItem reward) {
        debugPrint('AdMob: Kullanıcı ödülü kazandı: ${reward.amount} ${reward.type}');
        rewardGranted = true;
      },
    );
  }

  static Future<bool> _loadRewardedWithDialog(BuildContext context) async {
    final adUnitId = rewardedAdUnitId;
    if (adUnitId.isEmpty || !context.mounted) return false;
    final loadingText = AppLanguage.of(context, listen: false).translateDynamic('Kısa video reklam hazırlanıyor...');

    bool dialogOpen = true;
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => PopScope(
        canPop: false,
        child: AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
          content: Row(
            children: [
              const SizedBox(
                width: 24,
                height: 24,
                child: CircularProgressIndicator(strokeWidth: 2.6, color: Color(0xFF1B5E20)),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Text(
                  loadingText,
                  style: const TextStyle(fontSize: 13.5, fontWeight: FontWeight.w600),
                ),
              ),
            ],
          ),
        ),
      ),
    ).then((_) => dialogOpen = false);

    final completer = Completer<bool>();

    if (Platform.isIOS) {
      RewardedInterstitialAd.load(
        adUnitId: adUnitId,
        request: const AdRequest(),
        rewardedInterstitialAdLoadCallback: RewardedInterstitialAdLoadCallback(
          onAdLoaded: (ad) {
            _rewardedInterstitialAd = ad;
            _isRewardedLoading = false;
            if (!completer.isCompleted) completer.complete(true);
          },
          onAdFailedToLoad: (error) {
            _rewardedInterstitialAd = null;
            _isRewardedLoading = false;
            debugPrint('AdMob: iOS Ödüllü Reklam Anlık Yüklenemedi: $error');
            if (!completer.isCompleted) completer.complete(false);
          },
        ),
      );
    } else {
      RewardedAd.load(
        adUnitId: adUnitId,
        request: const AdRequest(),
        rewardedAdLoadCallback: RewardedAdLoadCallback(
          onAdLoaded: (ad) {
            _rewardedAd = ad;
            _isRewardedLoading = false;
            if (!completer.isCompleted) completer.complete(true);
          },
          onAdFailedToLoad: (error) {
            _rewardedAd = null;
            _isRewardedLoading = false;
            debugPrint('AdMob: Ödüllü Reklam Anlık Yüklenemedi: $error');
            if (!completer.isCompleted) completer.complete(false);
          },
        ),
      );
    }

    final result = await completer.future.timeout(
      const Duration(seconds: 10),
      onTimeout: () => false,
    );

    if (dialogOpen && context.mounted) {
      Navigator.of(context, rootNavigator: true).pop();
    }
    return result;
  }

  static void _showAdUnavailableSnackBar(BuildContext context) {
    final msg = AppLanguage.of(context, listen: false).translateDynamic(
      'Video reklam şu anda yüklenemedi. Lütfen internet bağlantınızı kontrol edip tekrar deneyin.',
    );
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: const Color(0xFFC62828),
        content: Text(msg),
        duration: const Duration(seconds: 3),
      ),
    );
  }

  // ==========================================
  // 2. AKILLI GEÇİŞ REKLAMI (SMART INTERSTITIAL)
  // ==========================================

  /// Pre-loads an interstitial ad in the background
  static void loadInterstitialAd() {
    if (kIsWeb || _isInterstitialLoading || _interstitialAd != null) return;
    final adUnitId = interstitialAdUnitId;
    if (adUnitId.isEmpty) return;

    _isInterstitialLoading = true;
    InterstitialAd.load(
      adUnitId: adUnitId,
      request: const AdRequest(),
      adLoadCallback: InterstitialAdLoadCallback(
        onAdLoaded: (ad) {
          _interstitialAd = ad;
          _isInterstitialLoading = false;
          debugPrint('AdMob: Geçiş Reklamı Hazır.');
        },
        onAdFailedToLoad: (error) {
          _interstitialAd = null;
          _isInterstitialLoading = false;
          debugPrint('AdMob: Geçiş Reklamı Yüklenemedi: $error');
        },
      ),
    );
  }

  /// Triggers an action completion check. Only shows ad if threshold & cooldown conditions are met.
  static void onActionCompleted({VoidCallback? onFinished}) {
    if (kIsWeb || GlobalState.isPatiPlus) {
      onFinished?.call();
      return;
    }

    _completedActionCount++;
    final now = DateTime.now();

    final bool meetsThreshold = _completedActionCount >= actionThreshold;
    final bool meetsCooldown = _lastInterstitialShownTime == null ||
        now.difference(_lastInterstitialShownTime!) >= cooldownDuration;

    if (meetsThreshold && meetsCooldown && _interstitialAd != null) {
      _interstitialAd!.fullScreenContentCallback = FullScreenContentCallback(
        onAdDismissedFullScreenContent: (ad) {
          ad.dispose();
          _interstitialAd = null;
          loadInterstitialAd();
          onFinished?.call();
        },
        onAdFailedToShowFullScreenContent: (ad, error) {
          ad.dispose();
          _interstitialAd = null;
          loadInterstitialAd();
          onFinished?.call();
        },
      );

      _lastInterstitialShownTime = now;
      _completedActionCount = 0; // Reset counter
      _interstitialAd!.show();
      _interstitialAd = null;
      debugPrint('AdMob: Akıllı Geçiş Reklamı Gösterildi (Frekans & Bekleme Kuralına Uygun).');
    } else {
      // Reklam koşulları oluşmadı veya reklam hazır değil, kullanıcıyı bekletme
      if (_interstitialAd == null) {
        loadInterstitialAd();
      }
      onFinished?.call();
    }
  }

  /// Sayfa veya sekme geçişlerinde tatlı sıklıkla (3 geçişte bir, min 90 sn bekleme) geçiş reklamı gösterir.
  static void onScreenTransition({VoidCallback? onFinished}) {
    if (kIsWeb || GlobalState.isPatiPlus) {
      onFinished?.call();
      return;
    }

    _transitionCount++;
    final now = DateTime.now();

    final bool meetsThreshold = _transitionCount >= transitionThreshold;
    final bool meetsCooldown = _lastInterstitialShownTime == null ||
        now.difference(_lastInterstitialShownTime!) >= cooldownDuration;

    if (meetsThreshold && meetsCooldown && _interstitialAd != null) {
      _interstitialAd!.fullScreenContentCallback = FullScreenContentCallback(
        onAdDismissedFullScreenContent: (ad) {
          ad.dispose();
          _interstitialAd = null;
          loadInterstitialAd();
          onFinished?.call();
        },
        onAdFailedToShowFullScreenContent: (ad, error) {
          ad.dispose();
          _interstitialAd = null;
          loadInterstitialAd();
          onFinished?.call();
        },
      );

      _lastInterstitialShownTime = now;
      _transitionCount = 0; // Reset counter
      _interstitialAd!.show();
      _interstitialAd = null;
      debugPrint('AdMob: Sayfa Geçiş Reklamı Gösterildi.');
    } else {
      if (_interstitialAd == null) {
        loadInterstitialAd();
      }
      onFinished?.call();
    }
  }
}

// ==========================================
// 3. ZARİF ALT BANNER WIDGET (PATIBANNER)
// ==========================================

class PatiBannerAdWidget extends StatefulWidget {
  const PatiBannerAdWidget({super.key});

  @override
  State<PatiBannerAdWidget> createState() => _PatiBannerAdWidgetState();
}

class _PatiBannerAdWidgetState extends State<PatiBannerAdWidget> {
  BannerAd? _bannerAd;
  bool _isBannerLoaded = false;
  Timer? _retryTimer;
  int _retryCount = 0;
  static const int _maxRetries = 4;

  @override
  void initState() {
    super.initState();
    if (!GlobalState.isPatiPlus) {
      _loadBanner();
    }
  }

  void _loadBanner() {
    if (kIsWeb || !mounted) return;
    final adUnitId = AdService.bannerAdUnitId;
    if (adUnitId.isEmpty) return;

    _bannerAd?.dispose();
    _bannerAd = BannerAd(
      adUnitId: adUnitId,
      size: AdSize.banner,
      request: const AdRequest(),
      listener: BannerAdListener(
        onAdLoaded: (ad) {
          _retryCount = 0;
          if (mounted) {
            setState(() {
              _isBannerLoaded = true;
            });
          }
        },
        onAdFailedToLoad: (ad, error) {
          ad.dispose();
          _bannerAd = null;
          debugPrint('AdMob Banner Hatası (${error.code}): ${error.message}');
          if (mounted) {
            setState(() {
              _isBannerLoaded = false;
            });
            if (_retryCount < _maxRetries) {
              _retryCount++;
              _retryTimer?.cancel();
              _retryTimer = Timer(const Duration(seconds: 15), _loadBanner);
            }
          }
        },
      ),
    );

    _bannerAd?.load();
  }

  @override
  void dispose() {
    _retryTimer?.cancel();
    _bannerAd?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (GlobalState.isPatiPlus || !_isBannerLoaded || _bannerAd == null) {
      // PatiPlus destekçisi veya reklam yüklenmediğinde 0 piksel kapla
      return const SizedBox.shrink();
    }

    return Container(
      width: double.infinity,
      height: _bannerAd!.size.height.toDouble(),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: Colors.grey.shade200, width: 0.8)),
      ),
      child: AdWidget(ad: _bannerAd!),
    );
  }
}
