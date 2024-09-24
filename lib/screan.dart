import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:melion/HomeScreen.dart';
import 'language/controller/app_language.dart';
import 'dart:math' as math;
import 'package:step_progress_indicator/step_progress_indicator.dart';

const int maxFailedLoadAttempt1 = 3;

class MyNewScreen extends StatefulWidget {
  const MyNewScreen({super.key});

  @override
  State<MyNewScreen> createState() => _MyNewScreenState();
}

class _MyNewScreenState extends State<MyNewScreen> {
  static const AdRequest request = AdRequest(
    keywords: <String>['foo', 'bar'],
    contentUrl: 'http://foo.com/bar.html',
    nonPersonalizedAds: true,
  );
  InterstitialAd? _interstitialAd;
  int _numInterstitialLoadAttempts = 0;

  int countdown = 30;
  Timer? timer;
  @override
  void initState() {
    super.initState();
    _createInterstitialAd();
    startTimer();
  }

  void startTimer() {
    const duration = Duration(milliseconds: 50);
    timer = Timer.periodic(duration, (Timer t) {
      setState(() {
        if (countdown > 0) {
          countdown--;
        } else {
          t.cancel();
          stopTimer();
          if (_interstitialAd == null) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => const HomeScreen()),
            );
          } else {
            _showInterstitialAd();
          }
        }
      });
    });
  }

  @override
  void dispose() {
    // Called when the page is closed
    super.dispose();
  }

  void stopTimer() {
    timer?.cancel();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Color.fromARGB(255, 6, 11, 61),
                Color.fromARGB(255, 8, 16, 102),
              ]),
        ),
        width: MediaQuery.of(context).size.width,
        height: MediaQuery.of(context).size.height,
        child: GetBuilder<AppLanguage>(
            init: AppLanguage(),
            builder: (controller) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CircularStepProgressIndicator(
                      totalSteps: 30,
                      currentStep: 30 - countdown,
                      stepSize: 5,
                      unselectedColor: Colors.white,
                      selectedColor: const Color.fromARGB(255, 6, 11, 61),
                      padding: math.pi / 80,
                      width: 130,
                      height: 130,
                      child: const Center(
                        child: CircleAvatar(
                          backgroundColor: Colors.white,
                          backgroundImage: AssetImage("assets/icon.png"),
                          radius: 60,
                        ),
                      ),
                    ),
                  ],
                ),
              );
            }),
      ),
    );
  }

  void _createInterstitialAd() {
    InterstitialAd.load(
      
        adUnitId:'ca-app-pub-3940256099942544/1033173712',
          // adUnitId: 'ca-app-pub-9787888011319907/4505371818',
        request: request,
        adLoadCallback: InterstitialAdLoadCallback(
          onAdLoaded: (InterstitialAd ad) {
            _interstitialAd = ad;
            _numInterstitialLoadAttempts = 0;
            _interstitialAd!.setImmersiveMode(true);
          },
          onAdFailedToLoad: (LoadAdError error) {
            _numInterstitialLoadAttempts += 1;
            _interstitialAd = null;
            if (_numInterstitialLoadAttempts < maxFailedLoadAttempt1) {
              _createInterstitialAd();
            }
          },
        ));
  }

  void _showInterstitialAd() {
    if (_interstitialAd == null) {
      return;
    }
    _interstitialAd!.fullScreenContentCallback = FullScreenContentCallback(
      onAdShowedFullScreenContent: (InterstitialAd ad) =>
          // ignore: avoid_print
          print('ad onAdShowedFullScreenContent.'),
      onAdDismissedFullScreenContent: (InterstitialAd ad) {
        ad.dispose();
        _createInterstitialAd();
      },
      onAdFailedToShowFullScreenContent: (InterstitialAd ad, AdError error) {
        ad.dispose();
        _createInterstitialAd();
      },
    );
    _interstitialAd!.show();
    _interstitialAd = null;
      Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => const HomeScreen()),
            );
  }
}
