// ignore_for_file: file_names


import 'dart:math';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:melion/QuestionScreen.dart';
import 'package:melion/language/controller/app_language.dart';
import 'package:melion/questions.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:connectivity/connectivity.dart';
import 'package:share/share.dart';


const int maxFailedLoadAttempt2 = 3;
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool isOnline = true;
  // ignore: prefer_const_constructors
  static final AdRequest request = AdRequest(
    keywords: <String>['foo', 'bar'],
    contentUrl: 'http://foo.com/bar.html',
    nonPersonalizedAds: true,
  );

  // ignore: non_constant_identifier_names
  int Maxsolde = 0;
  int nbre = 0;
  int chance = 0;
  final AppLanguage appLanguage = Get.put(AppLanguage());
  // ignore: unused_field

  RewardedAd? _rewardedAd;
  int _numRewardedLoadAttempts = 0;
  int viewedCount = 0;
  DateTime lastViewedTime = DateTime(2000);

  @override
  initState() {
    super.initState();
   

    getnbr();
    connecxion();

    _loadLastViewedTime();
    _loadViewedCount();
   
 _createRewardedAd();

  }

  // ignore: unused_field

  @override
  void dispose() {
    super.dispose();
    _rewardedAd?.dispose();
  }
void _shareApp(String text) async {
  try {
    const String url = 'https://play.google.com/store/apps/details?id=com.esig.esig&pcampaignid=web_share';

    await Share.share('$text\n$url');
  } catch (e) {
    // ignore: avoid_print
    print('خطأ في مشاركة التطبيق: $e');
  }
}
  _loadViewedCount() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    int  chan =0;
    setState(() {
      try{
         chan = prefs.getInt('chance')!;
         if(canShowAdAgain()>=1){
       if(canShowAdAgain()<4){
          chance=chan+canShowAdAgain();
             prefs.setInt('chance', chance);
             _incrementViewedCount();
        }else{
   chance=chan+3;
             prefs.setInt('chance', chance);
             _incrementViewedCount();
  }
         }
      // ignore: empty_catches
      }catch(e){

      }
     
      
    });
  }

  _loadLastViewedTime() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      
      final storedTimeMillis = prefs.getInt('lastViewedTime') ?? 0;
      lastViewedTime = DateTime.fromMillisecondsSinceEpoch(storedTimeMillis);
    });
  }

  int canShowAdAgain() {
    final currentTime = DateTime.now();
    final timeDifference = currentTime.difference(lastViewedTime).inHours;
    return timeDifference;
  }

  _incrementViewedCount() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      
      lastViewedTime = DateTime.now();
      prefs.setInt('lastViewedTime', lastViewedTime.millisecondsSinceEpoch);
    });
  }

  connecxion() async {
    try {
      var connectivityResult = await Connectivity().checkConnectivity();
      setState(() {
        isOnline = connectivityResult == ConnectivityResult.wifi ||
            connectivityResult == ConnectivityResult.mobile;
      });
    } catch (e) {
      // ignore: avoid_print
      print("error $e");
    }

    // ignore: unrelated_type_equality_checks
    if (!isOnline) {
      try {
        // ignore: use_build_context_synchronously
        showDialog(
          barrierDismissible: false,
          context: context,
          builder: (BuildContext context) {
            return AlertDialog(
              backgroundColor: Colors.black,
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Center(
                    child: Text(
                      'nointernet'.tr,
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: MediaQuery.of(context).size.width * 0.04,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ],
              ),
              actions: <Widget>[
                Center(
                  child: TextButton(
                    onPressed: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                            builder: (context) => const HomeScreen()),
                      );
                    },
                    child: Text(
                      'again'.tr,
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: MediaQuery.of(context).size.width * 0.04,
                      ),
                    ),
                  ),
                ),
              ],
            );
          },
        );
      } catch (e) {
        // ignore: avoid_print
        print("error $e");
      }
      // ignore: use_build_context_synchronously
    }
  }

  getnbr() async {
    SharedPreferences pref = await SharedPreferences.getInstance();

    try {
      setState(() {
        Maxsolde = pref.getInt("solde")!;
      });
    }

    // ignore: empty_catches
    catch (e) {
      setState(() {
        Maxsolde = 0;
      });
    }
    try {
      setState(() {
        nbre = pref.getInt("nbre")!;
      });
    }

    // ignore: empty_catches
    catch (e) {
      setState(() {
        nbre = 0;
      });
    }
    try {
      setState(() {
        chance = pref.getInt("chance")!;
      });
    }

    // ignore: empty_catches
    catch (e) {
      setState(() {
        chance = 5;
      });
    }
    
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        return false;
      },
      child: Scaffold(
        body: Container(
            width: MediaQuery.of(context).size.width,
            height: MediaQuery.of(context).size.height,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Color.fromARGB(255, 6, 11, 61),
                  Color.fromARGB(255, 8, 16, 102),
                ],
              ),
            ),
            child: GetBuilder<AppLanguage>(
                init: AppLanguage(),
                builder: (controller) {
                  return SingleChildScrollView(
                    child: Padding(
                      padding: const EdgeInsets.all(10.0),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                SizedBox(
                                  height:
                                      MediaQuery.of(context).size.height * 0.05,
                                ),
                                Padding(
                                  padding: const EdgeInsets.all(20.0),
                                  child: Column(
                                    children: [
                                      Padding(
                                        padding: const EdgeInsets.all(5.0),
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Center(
                                              child: Text(
                                                "maxscor".tr,
                                                style: TextStyle(
                                                  color: Colors.white,
                                                  fontWeight: FontWeight.bold,
                                                  fontSize:
                                                      MediaQuery.of(context)
                                                              .size
                                                              .width *
                                                          0.04,
                                                ),
                                              ),
                                            ),
                                            Center(
                                              child: Text(
                                                "$Maxsolde \$",
                                                style: TextStyle(
                                                  color: Colors.white,
                                                  fontWeight: FontWeight.bold,
                                                  fontSize:
                                                      MediaQuery.of(context)
                                                              .size
                                                              .width *
                                                          0.05,
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      Container(
                                        height:
                                            MediaQuery.of(context).size.height *
                                                0.003,
                                        width: double.infinity,
                                        color: Colors.white,
                                      ),
                                    ],
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.all(20.0),
                                  child: Column(
                                    children: [
                                      Padding(
                                        padding: const EdgeInsets.all(5.0),
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Center(
                                              child: Text(
                                                "nbre".tr,
                                                style: TextStyle(
                                                  color: Colors.white,
                                                  fontWeight: FontWeight.bold,
                                                  fontSize:
                                                      MediaQuery.of(context)
                                                              .size
                                                              .width *
                                                          0.04,
                                                ),
                                              ),
                                            ),
                                            Center(
                                              child: Text(
                                                "$nbre",
                                                style: TextStyle(
                                                  color: Colors.white,
                                                  fontWeight: FontWeight.bold,
                                                  fontSize:
                                                      MediaQuery.of(context)
                                                              .size
                                                              .width *
                                                          0.05,
                                                ),
                                                textAlign: TextAlign.center,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      Container(
                                        height:
                                            MediaQuery.of(context).size.height *
                                                0.003,
                                        width: double.infinity,
                                        color: Colors.white,
                                      ),
                                    ],
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.all(20.0),
                                  child: Column(
                                    children: [
                                      Padding(
                                        padding: const EdgeInsets.all(5.0),
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Center(
                                              child: Text(
                                                "chance".tr,
                                                style: TextStyle(
                                                  color: Colors.white,
                                                  fontWeight: FontWeight.bold,
                                                  fontSize:
                                                      MediaQuery.of(context)
                                                              .size
                                                              .width *
                                                          0.04,
                                                ),
                                              ),
                                            ),
                                            Center(
                                              child: Text(
                                                "$chance",
                                                style: TextStyle(
                                                  color: Colors.white,
                                                  fontWeight: FontWeight.bold,
                                                  fontSize:
                                                      MediaQuery.of(context)
                                                              .size
                                                              .width *
                                                          0.05,
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      Container(
                                        height:
                                            MediaQuery.of(context).size.height *
                                                0.003,
                                        width: double.infinity,
                                        color: Colors.white,
                                      ),
                                    ],
                                  ),
                                ),
                                Column(
                                  children: [
                                    Center(
                                      child: Text(
                                        'watch1'.tr,
                                        style:  TextStyle(
                                                  color: Colors.white,
                                                  fontWeight: FontWeight.bold,
                                                  fontSize:
                                                      MediaQuery.of(context)
                                                              .size
                                                              .width *
                                                          0.04,
                                                ),
                                        textAlign: TextAlign.center,
                                      ),
                                    ),
                                    SizedBox(
                                      height:
                                          MediaQuery.of(context).size.height *
                                              0.01,
                                    ),
                                  _rewardedAd != null
                                        ? Center(
                                          child: Text(
                                              'watch2'.tr,
                                              style:  TextStyle(
                                                  fontSize:  MediaQuery.of(context)
                                                  .size
                                                  .width *
                                              0.035,
                                                  color: Colors.white),
                                           textAlign: TextAlign.center,
                                            ),
                                        )
                                        : Center(
                                          child: Text(
                                              'watch3'.tr,
                                              style:  TextStyle(
                                                  fontSize:  MediaQuery.of(context)
                                                  .size
                                                  .width *
                                              0.035,
                                           
                                                  color: Colors.white),
                                             textAlign: TextAlign.center,
                                            ),
                                        ),
                                         SizedBox(
                                      height:
                                          MediaQuery.of(context).size.height *
                                              0.02,
                                    ),
                                    ElevatedButton(
                                      onPressed: _rewardedAd != null
                                          ? () {
                                             
                                              _showRewardedAd();
                                            }
                                          : null,
                                      style: ElevatedButton.styleFrom(
                                          fixedSize: Size(
                                              MediaQuery.of(context)
                                                      .size
                                                      .width *
                                                  0.7,
                                              MediaQuery.of(context)
                                                      .size
                                                      .height *
                                                  0.07),
                                          shape: RoundedRectangleBorder(
                                            borderRadius:
                                                BorderRadius.circular(30),
                                            side: const BorderSide(
                                                color: Colors.white,
                                                width: 2.0),
                                          ),
                                          backgroundColor: Colors.white),
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceEvenly,
                                        children: [
                                          Icon(
                                            Icons.play_arrow,
                                            color: Colors.black,
                                            size: MediaQuery.of(context)
                                                    .size
                                                    .height *
                                                0.04,
                                          ),
                                          Text(
                                            'watch'.tr,
                                            style: TextStyle(
                                              color: Colors.black,
                                              fontSize: MediaQuery.of(context)
                                                      .size
                                                      .width *
                                                  0.04,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                                SizedBox(
                                  height:
                                      MediaQuery.of(context).size.height * 0.005,
                                ),
                                Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.all(20.0),
                                      child: Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          ElevatedButton(
                                            onPressed: chance < 1
                                                ? null
                                                : () async {
                                                    SharedPreferences pref =
                                                        await SharedPreferences
                                                            .getInstance();
                                                    chance = chance - 1;
                                                    pref.setInt(
                                                        "chance", chance);
                                                    Random random = Random();
                                                    int randomNumber = 0;
                                                    randomNumber =
                                                        random.nextInt(93);
                                                    List listes = [];
                                                    listes.add(randomNumber);

                                                    // ignore: use_build_context_synchronously
                                                    Navigator.push(
                                                      context,
                                                      MaterialPageRoute(
                                                        builder: (context) =>
                                                            QuestionScreen(
                                                          question: Questions
                                                                  .questions[
                                                              randomNumber],
                                                          Is5050Used: false,
                                                          Audience: false,
                                                          IsPhoneAFriend: false,
                                                          Scor: 0,
                                                          Nbquestion: 1,
                                                          Listes: listes,
                                                        ),
                                                      ),
                                                      // ignore: use_build_context_synchronously
                                                    );
                                                  },
                                            style: ElevatedButton.styleFrom(
                                                fixedSize: Size(
                                                    MediaQuery.of(context)
                                                            .size
                                                            .width *
                                                        0.75,
                                                    MediaQuery.of(context)
                                                            .size
                                                            .height *
                                                        0.07),
                                                shape: RoundedRectangleBorder(
                                                  borderRadius:
                                                      BorderRadius.circular(30),
                                                  side: const BorderSide(
                                                      color: Colors.white,
                                                      width: 2.0),
                                                ),
                                                backgroundColor: Colors.white),
                                            child: Text(
                                              'commance'.tr,
                                              style: TextStyle(
                                                color: Colors.black,
                                                fontSize: MediaQuery.of(context)
                                                        .size
                                                        .width *
                                                    0.04,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                          ),
                                          SizedBox(
                                            height: MediaQuery.of(context)
                                                    .size
                                                    .height *
                                                0.02,
                                          ),
                                          ElevatedButton(
                                            onPressed: () => _shareApp("nom".tr),
                                            style: ElevatedButton.styleFrom(
                                                fixedSize: Size(
                                                    MediaQuery.of(context)
                                                            .size
                                                            .width *
                                                        0.75,
                                                    MediaQuery.of(context)
                                                            .size
                                                            .height *
                                                        0.07),
                                                shape: RoundedRectangleBorder(
                                                  borderRadius:
                                                      BorderRadius.circular(30),
                                                  side: const BorderSide(
                                                      color: Colors.white,
                                                      width: 2.0),
                                                ),
                                                backgroundColor: Colors.white),
                                            child: Text(
                                              'char'.tr,
                                              style: TextStyle(
                                                color: Colors.black,
                                                fontSize: MediaQuery.of(context)
                                                        .size
                                                        .width *
                                                    0.04,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              ElevatedButton(
                                onPressed: () {
                                  showDialog(
                                      barrierColor: Colors.transparent,
                                      barrierDismissible: true,
                                      useSafeArea: true,
                                      context: context,
                                      builder: (BuildContext context) {
                                        return Dialog(
                                          backgroundColor: Colors.transparent,
                                          child: Column(
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                              Container(
                                                width: MediaQuery.of(context)
                                                        .size
                                                        .width *
                                                    0.65,
                                                height: MediaQuery.of(context)
                                                        .size
                                                        .height *
                                                    0.6,
                                                decoration: BoxDecoration(
                                                    gradient:
                                                        const LinearGradient(
                                                      begin:
                                                          Alignment.topCenter,
                                                      end: Alignment
                                                          .bottomCenter,
                                                      colors: [
                                                        Color.fromARGB(
                                                            255, 8, 15, 83),
                                                        Color.fromARGB(
                                                            255, 10, 20, 128),
                                                      ],
                                                    ),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            10.0),
                                                    border: Border.all(
                                                      color: Colors.black,
                                                      width: 2.0,
                                                    )),
                                                alignment: Alignment.center,
                                                child: Padding(
                                                  padding: const EdgeInsets
                                                      .symmetric(
                                                      vertical: 15.0),
                                                  child: Padding(
                                                    padding: const EdgeInsets
                                                        .symmetric(
                                                        horizontal: 20),
                                                    child: Column(
                                                      mainAxisAlignment:
                                                          MainAxisAlignment
                                                              .start,
                                                      children: [
                                                        InkWell(
                                                          onTap: () {
                                                            appLanguage
                                                                .changeLanguage(
                                                                    'ar');
                                                            Get.updateLocale(
                                                                const Locale(
                                                                    'ar'));
                                                            Navigator.pop(
                                                                context);
                                                          },
                                                          child: Container(
                                                            width: MediaQuery.of(
                                                                        context)
                                                                    .size
                                                                    .width *
                                                                0.5,
                                                            height: MediaQuery.of(
                                                                        context)
                                                                    .size
                                                                    .height *
                                                                0.07,
                                                            decoration:
                                                                BoxDecoration(
                                                              color:
                                                                  Colors.white,
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          10),
                                                            ),
                                                            child: Center(
                                                              child: Text(
                                                                "العربية".tr,
                                                                style:
                                                                    TextStyle(
                                                                  color: Colors
                                                                      .black,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .bold,
                                                                  fontSize: MediaQuery.of(
                                                                              context)
                                                                          .size
                                                                          .width *
                                                                      0.04,
                                                                ),
                                                              ),
                                                            ),
                                                          ),
                                                        ),
                                                        SizedBox(
                                                          height: MediaQuery.of(
                                                                      context)
                                                                  .size
                                                                  .height *
                                                              0.02,
                                                        ),
                                                        InkWell(
                                                          onTap: () {
                                                            appLanguage
                                                                .changeLanguage(
                                                                    'en');
                                                            Get.updateLocale(
                                                                const Locale(
                                                                    'en'));
                                                            Navigator.pop(
                                                                context);
                                                          },
                                                          child: Container(
                                                            width: MediaQuery.of(
                                                                        context)
                                                                    .size
                                                                    .width *
                                                                0.5,
                                                            height: MediaQuery.of(
                                                                        context)
                                                                    .size
                                                                    .height *
                                                                0.07,
                                                            decoration:
                                                                BoxDecoration(
                                                              color:
                                                                  Colors.white,
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          10),
                                                            ),
                                                            child: Center(
                                                              child: Text(
                                                                "English".tr,
                                                                style:
                                                                    TextStyle(
                                                                  color: Colors
                                                                      .black,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .bold,
                                                                  fontSize: MediaQuery.of(
                                                                              context)
                                                                          .size
                                                                          .width *
                                                                      0.04,
                                                                ),
                                                              ),
                                                            ),
                                                          ),
                                                        ),
                                                        SizedBox(
                                                          height: MediaQuery.of(
                                                                      context)
                                                                  .size
                                                                  .height *
                                                              0.02,
                                                        ),
                                                        InkWell(
                                                          onTap: () {
                                                            appLanguage
                                                                .changeLanguage(
                                                                    'fr');
                                                            Get.updateLocale(
                                                                const Locale(
                                                                    'fr'));
                                                            Navigator.pop(
                                                                context);
                                                          },
                                                          child: Container(
                                                            width: MediaQuery.of(
                                                                        context)
                                                                    .size
                                                                    .width *
                                                                0.5,
                                                            height: MediaQuery.of(
                                                                        context)
                                                                    .size
                                                                    .height *
                                                                0.07,
                                                            decoration:
                                                                BoxDecoration(
                                                              color:
                                                                  Colors.white,
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          10),
                                                            ),
                                                            child: Center(
                                                              child: Text(
                                                                "Français".tr,
                                                                style:
                                                                    TextStyle(
                                                                  color: Colors
                                                                      .black,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .bold,
                                                                  fontSize: MediaQuery.of(
                                                                              context)
                                                                          .size
                                                                          .width *
                                                                      0.04,
                                                                ),
                                                              ),
                                                            ),
                                                          ),
                                                        ),
                                                        SizedBox(
                                                          height: MediaQuery.of(
                                                                      context)
                                                                  .size
                                                                  .height *
                                                              0.02,
                                                        ),
                                                        InkWell(
                                                          onTap: () {
                                                            appLanguage
                                                                .changeLanguage(
                                                                    'ur');
                                                            Get.updateLocale(
                                                                const Locale(
                                                                    'ur'));
                                                            Navigator.pop(
                                                                context);
                                                          },
                                                          child: Container(
                                                            width: MediaQuery.of(
                                                                        context)
                                                                    .size
                                                                    .width *
                                                                0.5,
                                                            height: MediaQuery.of(
                                                                        context)
                                                                    .size
                                                                    .height *
                                                                0.07,
                                                            decoration:
                                                                BoxDecoration(
                                                              color:
                                                                  Colors.white,
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          10),
                                                            ),
                                                            child: Center(
                                                              child: Text(
                                                                "اردو".tr,
                                                                style:
                                                                    TextStyle(
                                                                  color: Colors
                                                                      .black,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .bold,
                                                                  fontSize: MediaQuery.of(
                                                                              context)
                                                                          .size
                                                                          .width *
                                                                      0.04,
                                                                ),
                                                              ),
                                                            ),
                                                          ),
                                                        ),
                                                        SizedBox(
                                                          height: MediaQuery.of(
                                                                      context)
                                                                  .size
                                                                  .height *
                                                              0.02,
                                                        ),
                                                        InkWell(
                                                          onTap: () {
                                                            appLanguage
                                                                .changeLanguage(
                                                                    'id');
                                                            Get.updateLocale(
                                                                const Locale(
                                                                    'id'));
                                                            Navigator.pop(
                                                                context);
                                                          },
                                                          child: Container(
                                                            width: MediaQuery.of(
                                                                        context)
                                                                    .size
                                                                    .width *
                                                                0.5,
                                                            height: MediaQuery.of(
                                                                        context)
                                                                    .size
                                                                    .height *
                                                                0.07,
                                                            decoration:
                                                                BoxDecoration(
                                                              color:
                                                                  Colors.white,
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          10),
                                                            ),
                                                            child: Center(
                                                              child: Text(
                                                                "Bahasa Indonesia"
                                                                    .tr,
                                                                style:
                                                                    TextStyle(
                                                                  color: Colors
                                                                      .black,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .bold,
                                                                  fontSize: MediaQuery.of(
                                                                              context)
                                                                          .size
                                                                          .width *
                                                                      0.04,
                                                                ),
                                                              ),
                                                            ),
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                ),
                                              ),
                                              const SizedBox(
                                                height: 5,
                                              ),
                                              ElevatedButton(
                                                style: ElevatedButton.styleFrom(
                                                  fixedSize: Size(
                                                      MediaQuery.of(context)
                                                              .size
                                                              .width *
                                                          0.65,
                                                      MediaQuery.of(context)
                                                              .size
                                                              .height *
                                                          0.07),
                                                  shape: RoundedRectangleBorder(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            30),
                                                    side: const BorderSide(
                                                        color: Colors.white,
                                                        width: 2.0),
                                                  ),
                                                  backgroundColor:
                                                      const Color.fromARGB(
                                                          255, 10, 20, 128),
                                                ),
                                                onPressed: () async {
                                                  Navigator.pop(context);
                                                },
                                                child: Text(
                                                  'frm'.tr,
                                                  style: TextStyle(
                                                    color: Colors.white,
                                                    fontSize:
                                                        MediaQuery.of(context)
                                                                .size
                                                                .width *
                                                            0.04,
                                                    fontWeight: FontWeight.bold,
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        );
                                      });
                                },
                                style: ElevatedButton.styleFrom(
                                    fixedSize: Size(
                                      MediaQuery.of(context).size.width * 0.45,
                                      MediaQuery.of(context).size.height * 0.08,
                                    ),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(30),
                                      side: const BorderSide(
                                          color: Colors.white, width: 2.0),
                                    ),
                                    backgroundColor: Colors.white),
                                child: Text(
                                  'changelang'.tr,
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontSize:
                                        MediaQuery.of(context).size.width *
                                            0.04,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                              Container(
                                width: MediaQuery.of(context).size.width * 0.3,
                                height:
                                    MediaQuery.of(context).size.height * 0.09,
                                decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(30.0),
                                    border: Border.all(
                                      width: 2.0,
                                    )),
                                child: Center(
                                    child: Text(
                                  "lang".tr,
                                  style: TextStyle(
                                      fontSize:
                                          MediaQuery.of(context).size.width *
                                              0.04,
                                      fontWeight: FontWeight.bold),
                                )),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  );
                })),
      ),
    );
  }
void _createRewardedAd() {
    RewardedAd.load(

      // adUnitId:'ca-app-pub-9787888011319907/4852428233',

     adUnitId: 'ca-app-pub-3940256099942544/5224354917',
      

       
        request: request,
        rewardedAdLoadCallback: RewardedAdLoadCallback(
          onAdLoaded: (RewardedAd ad) {
         setState(() {
             _rewardedAd = ad;
         }); 
            _numRewardedLoadAttempts = 0;
          },
          onAdFailedToLoad: (LoadAdError error) {
            _rewardedAd = null;
            _numRewardedLoadAttempts += 1;
            if (_numRewardedLoadAttempts < maxFailedLoadAttempt2) {
              _createRewardedAd();
            }
          },
        ));
  }

  void _showRewardedAd() {
    if (_rewardedAd == null) {
      // ignore: avoid_print
      print('Warning: attempt to show rewarded before loaded.');
      return;
    }
    _rewardedAd!.fullScreenContentCallback = FullScreenContentCallback(
      onAdShowedFullScreenContent: (RewardedAd ad) =>
          // ignore: avoid_print
          print('ad onAdShowedFullScreenContent.'),
      onAdDismissedFullScreenContent: (RewardedAd ad) {
        // ignore: avoid_print
        print('$ad onAdDismissedFullScreenContent.');
        ad.dispose();
        _createRewardedAd();
      },
      onAdFailedToShowFullScreenContent: (RewardedAd ad, AdError error) {
        // ignore: avoid_print
        print('$ad onAdFailedToShowFullScreenContent: $error');
        ad.dispose();
        _createRewardedAd();
      },
    );

    _rewardedAd!.setImmersiveMode(true);
    _rewardedAd!.show(
        onUserEarnedReward: (AdWithoutView ad, RewardItem reward) async {
      SharedPreferences pref = await SharedPreferences.getInstance();

      try {
        chance = pref.getInt("chance")!;
      } catch (e) {
        // ignore: avoid_print
        print("erreur");
      }
      setState(() => chance += 3);
      pref.setInt("chance", chance);
      // _incrementViewedCount();
    });

    _rewardedAd = null;
  }




}
