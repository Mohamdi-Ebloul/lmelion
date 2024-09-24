// ignore_for_file: file_names

import 'dart:async';
import 'dart:math' as math;
import 'dart:math';
import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:melion/HomeScreen.dart';
import 'package:melion/questions.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:step_progress_indicator/step_progress_indicator.dart';


const int maxFailedLoadAttempt3 = 3;
class QuestionScreen extends StatefulWidget {
  final Question question;
  // ignore: non_constant_identifier_names
  final bool Is5050Used;
  // ignore: non_constant_identifier_names
  final bool Audience;
  // ignore: non_constant_identifier_names
  final bool IsPhoneAFriend;
  // ignore: non_constant_identifier_names
  final int Scor;
  // ignore: non_constant_identifier_names
  final int Nbquestion;
  // ignore: non_constant_identifier_names
  final List Listes;

  const QuestionScreen(
      {super.key,
      required this.question,
      // ignore: non_constant_identifier_names
      required this.Is5050Used,
      // ignore: non_constant_identifier_names
      required this.Audience,
      // ignore: non_constant_identifier_names
      required this.IsPhoneAFriend,
      // ignore: non_constant_identifier_names
      required this.Scor,
      // ignore: non_constant_identifier_names
      required this.Nbquestion,
      // ignore: non_constant_identifier_names
      required this.Listes});

  @override
  // ignore: library_private_types_in_public_api
  _QuestionScreenState createState() => _QuestionScreenState();
}

class _QuestionScreenState extends State<QuestionScreen> {
   static const AdRequest request = AdRequest(
    keywords: <String>['foo', 'bar'],
    contentUrl: 'http://foo.com/bar.html',
    nonPersonalizedAds: true,
  );
   InterstitialAd? _interstitialAd;
  int _numInterstitialLoadAttempts = 0;

  int selectedAnswer = -1;
  bool isAnswered = false;
  bool isCorrectAnswered = false;
  Timer? timer;
  int countdown = 30;
  Color _progressColor = Colors.yellow;
  late int score;
  late int nbquestion;
  late bool is5050Used;
  late bool audience;
  late bool isPhoneAFriend;
  late Question _question;
  bool click = false;
  List listes = [];



  @override
  void initState() {
    super.initState();
      _createInterstitialAd();
    _question = Question('', [], '');
    _question = widget.question.copyWith();
    is5050Used = widget.Is5050Used;
    audience = widget.Audience;
    isPhoneAFriend = widget.IsPhoneAFriend;
    score = widget.Scor;
    nbquestion = widget.Nbquestion;
    listes = widget.Listes;

    startTimer();
    
      
        
  }

 final player = AudioPlayer();
 Future<void> playMusic1() async {
  
   try{
    await player.play(AssetSource('1.mp3'));
   }
   catch(e){
  // ignore: avoid_print
  print('Error playing music: $e');
   }
     
  }
  Future<void> playMusic2() async {
  
   try{
    await player.play(AssetSource('2.mp3'));
   }
   catch(e){
  // ignore: avoid_print
  print('Error playing music: $e');
   }
     
  }
// ignore: non_constant_identifier_names
Future<void> StopMusic() async {
  try {
    await player.stop();
  } catch (e) {
    // ignore: avoid_print
    print('Error pausing music: $e');
  }
}

  @override
  void dispose() {
    // Called when the page is closed
    player.dispose();
    super.dispose();
  }


  void startTimer() {
    const duration = Duration(seconds: 1);
    timer = Timer.periodic(duration, (Timer t) {
      setState(() {
        if (countdown > 0) {
          countdown--;

          // إذا كانت تبقى عشر ثوانٍ، قم بتغيير لون الدائرة إلى الأحمر
          if (countdown == 10) {
            _progressColor = Colors.red;
          }
        } else {
          t.cancel();
          if (!isAnswered) {
            showResul(false);
          }
        }
      });
    });
      playMusic1();
  }

  void stopTimer() {
    timer?.cancel();
  }

  void goToHomeScreen() {
    stopTimer();
StopMusic();
if(_interstitialAd==null){
 Navigator.pushReplacement(
            context,
            MaterialPageRoute(
                builder: (context) =>  const HomeScreen()),
          );
}else{
  _showInterstitialAd();
}

   
  }

  void showResul(bool isCorrect) {
    stopTimer();
    StopMusic();
    showDialog(
      barrierColor: Colors.transparent,
      barrierDismissible: false,
      useSafeArea: true,
      context: context,
      builder: (BuildContext context) {
        return isCorrect && score < 500000
            ? Dialog(
                backgroundColor: Colors.transparent,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: MediaQuery.of(context).size.width * 0.6,
                      decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              Color.fromARGB(255, 8, 15, 83),
                              Color.fromARGB(255, 10, 20, 128),
                            ],
                            // colors: [
                            //   Color.fromARGB(255, 55, 8, 117),
                            //   Color.fromARGB(255, 63, 5, 139)
                            // ],
                          ),
                          borderRadius: BorderRadius.circular(10.0),
                          border: Border.all(
                            color: Colors.black,
                            width: 2.0,
                          )),
                      alignment: Alignment.center,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 15.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              width: MediaQuery.of(context).size.width * 0.6,
                              decoration: score == 250000
                                  ? BoxDecoration(
                                      color: Colors.black,
                                      borderRadius: BorderRadius.circular(10.0),
                                      border: Border.all(
                                        color: Colors.white,
                                        width: 2.0,
                                      ))
                                  : null,
                              child: Padding(
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 20),
                                child: Text(
                                  "15.   1000000",
                                  style: TextStyle(
                                    color: score == 250000
                                        ? Colors.yellow
                                        : Colors.yellow,
                                    fontWeight: FontWeight.bold,
                                    fontSize:
                                        MediaQuery.of(context).size.width *
                                            0.04,
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(
                              height: MediaQuery.of(context).size.height * 0.01,
                            ),
                            Container(
                              width: MediaQuery.of(context).size.width * 0.6,
                              decoration: score == 125000
                                  ? BoxDecoration(
                                      color: Colors.black,
                                      borderRadius: BorderRadius.circular(10.0),
                                      border: Border.all(
                                        color: Colors.white,
                                        width: 2.0,
                                      ))
                                  : null,
                              child: Padding(
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 20),
                                child: Text(
                                  "14.   500000",
                                  style: TextStyle(
                                    color: score == 125000
                                        ? Colors.yellow
                                        : Colors.white,
                                    fontWeight: FontWeight.bold,
                                    fontSize:
                                        MediaQuery.of(context).size.width *
                                            0.04,
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(
                              height: MediaQuery.of(context).size.height * 0.01,
                            ),
                            Container(
                              width: MediaQuery.of(context).size.width * 0.6,
                              decoration: score == 64000
                                  ? BoxDecoration(
                                      color: Colors.black,
                                      borderRadius: BorderRadius.circular(10.0),
                                      border: Border.all(
                                        color: Colors.white,
                                        width: 2.0,
                                      ))
                                  : null,
                              child: Padding(
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 20),
                                child: Text(
                                  "13.   250000",
                                  style: TextStyle(
                                    color: score == 64000
                                        ? Colors.yellow
                                        : Colors.white,
                                    fontWeight: FontWeight.bold,
                                    fontSize:
                                        MediaQuery.of(context).size.width *
                                            0.04,
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(
                              height: MediaQuery.of(context).size.height * 0.01,
                            ),
                            Container(
                              width: MediaQuery.of(context).size.width * 0.6,
                              decoration: score == 32000
                                  ? BoxDecoration(
                                      color: Colors.black,
                                      borderRadius: BorderRadius.circular(10.0),
                                      border: Border.all(
                                        color: Colors.white,
                                        width: 2.0,
                                      ))
                                  : null,
                              child: Padding(
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 20),
                                child: Text(
                                  "12.   125000",
                                  style: TextStyle(
                                    color: score == 32000
                                        ? Colors.yellow
                                        : Colors.white,
                                    fontWeight: FontWeight.bold,
                                    fontSize:
                                        MediaQuery.of(context).size.width *
                                            0.04,
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(
                              height: MediaQuery.of(context).size.height * 0.01,
                            ),
                            Container(
                              width: MediaQuery.of(context).size.width * 0.6,
                              decoration: score == 16000
                                  ? BoxDecoration(
                                      color: Colors.black,
                                      borderRadius: BorderRadius.circular(10.0),
                                      border: Border.all(
                                        color: Colors.white,
                                        width: 2.0,
                                      ))
                                  : null,
                              child: Padding(
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 20),
                                child: Text(
                                  "11.   64000",
                                  style: TextStyle(
                                    color: score == 16000
                                        ? Colors.yellow
                                        : Colors.white,
                                    fontWeight: FontWeight.bold,
                                    fontSize:
                                        MediaQuery.of(context).size.width *
                                            0.04,
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(
                              height: MediaQuery.of(context).size.height * 0.01,
                            ),
                            Container(
                              width: MediaQuery.of(context).size.width * 0.6,
                              decoration: score == 8000
                                  ? BoxDecoration(
                                      color: Colors.black,
                                      borderRadius: BorderRadius.circular(10.0),
                                      border: Border.all(
                                        color: Colors.white,
                                        width: 2.0,
                                      ))
                                  : null,
                              child: Padding(
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 20),
                                child: Text(
                                  "10.   32000",
                                  style: TextStyle(
                                    color: score == 8000
                                        ? Colors.yellow
                                        : Colors.yellow,
                                    fontWeight: FontWeight.bold,
                                    fontSize:
                                        MediaQuery.of(context).size.width *
                                            0.04,
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(
                              height: MediaQuery.of(context).size.height * 0.01,
                            ),
                            Container(
                              width: MediaQuery.of(context).size.width * 0.6,
                              decoration: score == 4000
                                  ? BoxDecoration(
                                      color: Colors.black,
                                      borderRadius: BorderRadius.circular(10.0),
                                      border: Border.all(
                                        color: Colors.white,
                                        width: 2.0,
                                      ))
                                  : null,
                              child: Padding(
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 20),
                                child: Text(
                                  "9.   16000",
                                  style: TextStyle(
                                    color: score == 4000
                                        ? Colors.yellow
                                        : Colors.white,
                                    fontWeight: FontWeight.bold,
                                    fontSize:
                                        MediaQuery.of(context).size.width *
                                            0.04,
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(
                              height: MediaQuery.of(context).size.height * 0.01,
                            ),
                            Container(
                              width: MediaQuery.of(context).size.width * 0.6,
                              decoration: score == 2000
                                  ? BoxDecoration(
                                      color: Colors.black,
                                      borderRadius: BorderRadius.circular(10.0),
                                      border: Border.all(
                                        color: Colors.white,
                                        width: 2.0,
                                      ))
                                  : null,
                              child: Padding(
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 20),
                                child: Text(
                                  "8.   8000",
                                  style: TextStyle(
                                    color: score == 2000
                                        ? Colors.yellow
                                        : Colors.white,
                                    fontWeight: FontWeight.bold,
                                    fontSize:
                                        MediaQuery.of(context).size.width *
                                            0.04,
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(
                              height: MediaQuery.of(context).size.height * 0.01,
                            ),
                            Container(
                              width: MediaQuery.of(context).size.width * 0.6,
                              decoration: score == 1000
                                  ? BoxDecoration(
                                      color: Colors.black,
                                      borderRadius: BorderRadius.circular(10.0),
                                      border: Border.all(
                                        color: Colors.white,
                                        width: 2.0,
                                      ))
                                  : null,
                              child: Padding(
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 20),
                                child: Text(
                                  "7.   4000",
                                  style: TextStyle(
                                    color: score == 1000
                                        ? Colors.yellow
                                        : Colors.white,
                                    fontWeight: FontWeight.bold,
                                    fontSize:
                                        MediaQuery.of(context).size.width *
                                            0.04,
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(
                              height: MediaQuery.of(context).size.height * 0.01,
                            ),
                            Container(
                              width: MediaQuery.of(context).size.width * 0.6,
                              decoration: score == 500
                                  ? BoxDecoration(
                                      color: Colors.black,
                                      borderRadius: BorderRadius.circular(10.0),
                                      border: Border.all(
                                        color: Colors.white,
                                        width: 2.0,
                                      ))
                                  : null,
                              child: Padding(
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 20),
                                child: Text(
                                  "6.   2000",
                                  style: TextStyle(
                                    color: score == 500
                                        ? Colors.yellow
                                        : Colors.white,
                                    fontWeight: FontWeight.bold,
                                    fontSize:
                                        MediaQuery.of(context).size.width *
                                            0.04,
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(
                              height: MediaQuery.of(context).size.height * 0.01,
                            ),
                            Container(
                              width: MediaQuery.of(context).size.width * 0.6,
                              decoration: score == 300
                                  ? BoxDecoration(
                                      color: Colors.black,
                                      borderRadius: BorderRadius.circular(10.0),
                                      border: Border.all(
                                        color: Colors.white,
                                        width: 2.0,
                                      ))
                                  : null,
                              child: Padding(
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 20),
                                child: Text(
                                  "5.   1000",
                                  style: TextStyle(
                                    color: score == 300
                                        ? Colors.yellow
                                        : Colors.yellow,
                                    fontWeight: FontWeight.bold,
                                    fontSize:
                                        MediaQuery.of(context).size.width *
                                            0.04,
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(
                              height: MediaQuery.of(context).size.height * 0.01,
                            ),
                            Container(
                              width: MediaQuery.of(context).size.width * 0.6,
                              decoration: score == 200
                                  ? BoxDecoration(
                                      color: Colors.black,
                                      borderRadius: BorderRadius.circular(10.0),
                                      border: Border.all(
                                        color: Colors.white,
                                        width: 2.0,
                                      ))
                                  : null,
                              child: Padding(
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 20),
                                child: Text(
                                  "4.   500",
                                  style: TextStyle(
                                    color: score == 200
                                        ? Colors.yellow
                                        : Colors.white,
                                    fontWeight: FontWeight.bold,
                                    fontSize:
                                        MediaQuery.of(context).size.width *
                                            0.04,
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(
                              height: MediaQuery.of(context).size.height * 0.01,
                            ),
                            Container(
                              width: MediaQuery.of(context).size.width * 0.6,
                              decoration: score == 100
                                  ? BoxDecoration(
                                      color: Colors.black,
                                      borderRadius: BorderRadius.circular(10.0),
                                      border: Border.all(
                                        color: Colors.white,
                                        width: 2.0,
                                      ))
                                  : null,
                              child: Padding(
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 20),
                                child: Text(
                                  "3.   300",
                                  style: TextStyle(
                                    color: score == 100
                                        ? Colors.yellow
                                        : Colors.white,
                                    fontWeight: FontWeight.bold,
                                    fontSize:
                                        MediaQuery.of(context).size.width *
                                            0.04,
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(
                              height: MediaQuery.of(context).size.height * 0.01,
                            ),
                            Container(
                              width: MediaQuery.of(context).size.width * 0.6,
                              decoration: score == 0
                                  ? BoxDecoration(
                                      color: Colors.black,
                                      borderRadius: BorderRadius.circular(10.0),
                                      border: Border.all(
                                        color: Colors.white,
                                        width: 2.0,
                                      ))
                                  : null,
                              child: Padding(
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 20),
                                child: Text(
                                  "2.   200",
                                  style: TextStyle(
                                    color: score == 0
                                        ? Colors.yellow
                                        : Colors.white,
                                    fontWeight: FontWeight.bold,
                                    fontSize:
                                        MediaQuery.of(context).size.width *
                                            0.04,
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(
                              height: MediaQuery.of(context).size.height * 0.01,
                            ),
                            Container(
                                width: MediaQuery.of(context).size.width * 0.6,
                                decoration: score < 0
                                    ? BoxDecoration(
                                        color: Colors.black,
                                        borderRadius:
                                            BorderRadius.circular(10.0),
                                        border: Border.all(
                                          color: Colors.white,
                                          width: 2.0,
                                        ))
                                    : null,
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 20),
                                  child: Text(
                                    "1.   100",
                                    style: TextStyle(
                                      color: score < 0
                                          ? Colors.yellow
                                          : Colors.white,
                                      fontWeight: FontWeight.bold,
                                      fontSize:
                                          MediaQuery.of(context).size.width *
                                              0.04,
                                    ),
                                  ),
                                )),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(
                      height: MediaQuery.of(context).size.height * 0.02,
                    ),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                          fixedSize: Size(
                              MediaQuery.of(context).size.width * 0.6,
                              MediaQuery.of(context).size.height * 0.07),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                            side: const BorderSide(
                                color: Colors.white, width: 2.0),
                          ),
                          backgroundColor: Colors.black),
                      onPressed: () {
                        Navigator.pop(context);
                        if (isCorrect) {
                          // انتقل إلى السؤال التالي
                          if (score == 0) {
                            score = 100;
                          } else if (score == 100) {
                            score = 200;
                          } else if (score == 200) {
                            score = 300;
                          } else if (score == 300) {
                            score = 500;
                          } else if (score == 500) {
                            score = 1000;
                          } else if (score == 1000) {
                            score = 2000;
                          } else if (score == 2000) {
                            score = 4000;
                          } else if (score == 4000) {
                            score = 8000;
                          } else if (score == 8000) {
                            score = 16000;
                          } else if (score == 16000) {
                            score = 32000;
                          } else if (score == 32000) {
                            score = 64000;
                          } else if (score == 64000) {
                            score = 125000;
                          } else if (score == 125000) {
                            score = 250000;
                          } else if (score == 250000) {
                            score = 500000;
                          } else if (score == 500000) {
                            score = 1000000;
                          }
                          navigateToNextQuestion();
                        } else {
                          // انتقل إلى الصفحة الرئيسية
                          goToHomeScreen();
                        }
                      },
                      child: Text(
                        'frm'.tr,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: MediaQuery.of(context).size.width * 0.04,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              )
            : isCorrect && score == 500000
                ? Dialog(
                    backgroundColor: Colors.transparent,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          width: MediaQuery.of(context).size.width * 0.65,
                          height: MediaQuery.of(context).size.height * 0.3,
                          decoration: BoxDecoration(
                              gradient: const LinearGradient(
                                begin: Alignment.topCenter,
                                end: Alignment.bottomCenter,
                                colors: [
                                  Color.fromARGB(255, 0, 0, 0),
                                  Color.fromARGB(255, 4, 3, 5)
                                ],
                              ),
                              borderRadius: BorderRadius.circular(10.0),
                              border: Border.all(
                                color: Colors.black,
                                width: 2.0,
                              )),
                          alignment: Alignment.center,
                          child: Padding(
                            padding: const EdgeInsets.symmetric(vertical: 15.0),
                            child: Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 20),
                              child: Center(
                                child: Column(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceAround,
                                  children: [
                                    Center(
                                      child: Text(
                                        "mbrok".tr,
                                        style: TextStyle(
                                            fontWeight: FontWeight.bold,
                                            fontSize: MediaQuery.of(context)
                                                    .size
                                                    .width *
                                                0.04,
                                            color: Colors.white),
                                        textAlign: TextAlign.center,
                                      ),
                                    ),
                                    Center(
                                      child: Text(
                                        "youwin".tr,
                                        style: TextStyle(
                                            fontWeight: FontWeight.bold,
                                            fontSize: MediaQuery.of(context)
                                                    .size
                                                    .width *
                                                0.04,
                                            color: Colors.white),
                                        textAlign: TextAlign.center,
                                      ),
                                    ),
                                    Center(
                                      child: Text(
                                        "$score  \$".tr,
                                        style: TextStyle(
                                            fontWeight: FontWeight.bold,
                                            fontSize: MediaQuery.of(context)
                                                    .size
                                                    .width *
                                                0.04,
                                            color: Colors.yellow),
                                        textAlign: TextAlign.center,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                        SizedBox(
                          height: MediaQuery.of(context).size.height * 0.01,
                        ),
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                              fixedSize: Size(
                                  MediaQuery.of(context).size.width * 0.65,
                                  MediaQuery.of(context).size.height * 0.07),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(30),
                                side: const BorderSide(
                                    color: Colors.white, width: 2.0),
                              ),
                              backgroundColor: Colors.black),
                          onPressed: () async {
                            SharedPreferences pref =
                                await SharedPreferences.getInstance();
                            pref.setInt("solde", 1000000);

                            try {
                              int nbre = pref.getInt("nbre")!;
                              nbre = nbre + 1;
                              pref.setInt("nbre", nbre);
                              // ignore: empty_catches
                            } catch (e) {
                              pref.setInt("nbre", 1);
                            }

                            // ignore: use_build_context_synchronously
                            Navigator.pop(context);

                            // انتقل إلى الصفحة الرئيسية
                            goToHomeScreen();
                          },
                          child: Text(
                            'frm'.tr,
                            style: TextStyle(
                              color: Colors.white,
                              fontSize:
                                  MediaQuery.of(context).size.width * 0.04,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                  )
                : Dialog(
                    backgroundColor: Colors.transparent,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          width: MediaQuery.of(context).size.width * 0.65,
                          height: MediaQuery.of(context).size.height * 0.3,
                          decoration: BoxDecoration(
                              gradient: const LinearGradient(
                                begin: Alignment.topCenter,
                                end: Alignment.bottomCenter,
                                colors: [
                                  Color.fromARGB(255, 0, 0, 0),
                                  Color.fromARGB(255, 4, 3, 5)
                                ],
                              ),
                              borderRadius: BorderRadius.circular(10.0),
                              border: Border.all(
                                color: Colors.black,
                                width: 2.0,
                              )),
                          alignment: Alignment.center,
                          child: Padding(
                            padding: const EdgeInsets.symmetric(vertical: 15.0),
                            child: Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 20),
                              child: Center(
                                child: Column(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceAround,
                                  children: [
                                    Center(
                                      child: Text(
                                        "finjeux".tr,
                                        style: TextStyle(
                                            fontWeight: FontWeight.bold,
                                            fontSize: MediaQuery.of(context)
                                                    .size
                                                    .width *
                                                0.04,
                                            color: Colors.white),
                                        textAlign: TextAlign.center,
                                      ),
                                    ),
                                    Center(
                                      child: Text(
                                        "totalgagn".tr,
                                        style: TextStyle(
                                            fontWeight: FontWeight.bold,
                                            fontSize: MediaQuery.of(context)
                                                    .size
                                                    .width *
                                                0.04,
                                            color: Colors.white),
                                        textAlign: TextAlign.center,
                                      ),
                                    ),
                                    Center(
                                      child: Text(
                                        "$score  \$".tr,
                                        style: TextStyle(
                                            fontWeight: FontWeight.bold,
                                            fontSize: MediaQuery.of(context)
                                                    .size
                                                    .width *
                                                0.04,
                                            color: Colors.yellow),
                                        textAlign: TextAlign.center,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                        SizedBox(
                          height: MediaQuery.of(context).size.height * 0.01,
                        ),
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                              fixedSize: Size(
                                  MediaQuery.of(context).size.width * 0.65,
                                  MediaQuery.of(context).size.height * 0.07),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(30),
                                side: const BorderSide(
                                    color: Colors.white, width: 2.0),
                              ),
                              backgroundColor: Colors.black),
                          onPressed: () async {
                            SharedPreferences pref =
                                await SharedPreferences.getInstance();
                            int solde = 0;
                            try {
                              setState(() {
                                solde = pref.getInt("solde")!;
                              });
                            }

                            // ignore: empty_catches
                            catch (e) {
                              setState(() {
                                pref.setInt("solde", score);
                              });
                            }
                            if (solde < score) {
                              pref.setInt("solde", score);
                            }
                            // ignore: use_build_context_synchronously
                            Navigator.pop(context);

                            // انتقل إلى الصفحة الرئيسية
                            goToHomeScreen();
                          },
                          child: Text(
                            'frm'.tr,
                            style: TextStyle(
                              color: Colors.white,
                              fontSize:
                                  MediaQuery.of(context).size.width * 0.04,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
      },
    );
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
              // colors: [
              //   Color.fromARGB(255, 64, 6, 139),
              //   Color.fromARGB(255, 156, 4, 161)
              // ],
            ),
          ),
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(10.0),
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(top: 30.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Column(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            InkWell(
                              onTap:
                                  is5050Used ? null : () => use5050Lifeline(),
                              child: Container(
                                height:
                                    MediaQuery.of(context).size.height * 0.07,
                                width: MediaQuery.of(context).size.width * 0.25,
                                decoration: BoxDecoration(
                                    color: is5050Used
                                        ? Colors.transparent
                                        : Colors.white,
                                    borderRadius: BorderRadius.circular(30.0),
                                    border: Border.all(
                                      color: Colors.black,
                                      width: 2.0,
                                    )),
                                child: Center(
                                  child: Text(
                                    "50:50",
                                    style: TextStyle(
                                      color: Colors.black,
                                      fontWeight: FontWeight.bold,
                                      fontSize:
                                          MediaQuery.of(context).size.width *
                                              0.04,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(
                              height: MediaQuery.of(context).size.height * 0.02,
                            ),
                            InkWell(
                              onTap: audience ? null : () => Audiencefunction(),
                              child: Container(
                                height:
                                    MediaQuery.of(context).size.height * 0.07,
                                width: MediaQuery.of(context).size.width * 0.25,
                                decoration: BoxDecoration(
                                    color: audience
                                        ? Colors.transparent
                                        : Colors.white,
                                    borderRadius: BorderRadius.circular(30.0),
                                    border: Border.all(
                                      color: Colors.black,
                                      width: 2.0,
                                    )),
                                child: Center(
                                  child: Icon(
                                    Icons.group,
                                    size:
                                        MediaQuery.of(context).size.width * 0.1,
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(
                              height: MediaQuery.of(context).size.height * 0.02,
                            ),
                            InkWell(
                              onTap: isPhoneAFriend
                                  ? null
                                  : () => usePhoneAFriend(),
                              child: Container(
                                height:
                                    MediaQuery.of(context).size.height * 0.07,
                                width: MediaQuery.of(context).size.width * 0.25,
                                decoration: BoxDecoration(
                                    color: isPhoneAFriend
                                        ? Colors.transparent
                                        : Colors.white,
                                    borderRadius: BorderRadius.circular(30.0),
                                    border: Border.all(
                                      color: Colors.black,
                                      width: 2.0,
                                    )),
                                child: Center(
                                  child: Icon(
                                    Icons.phone,
                                    size:
                                        MediaQuery.of(context).size.width * 0.1,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                        Column(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            Container(
                              height: MediaQuery.of(context).size.height * 0.07,
                              width: MediaQuery.of(context).size.width * 0.35,
                              decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(30.0),
                                  border: Border.all(
                                    color: Colors.black,
                                    width: 2.0,
                                  )),
                              child: Center(
                                child: Text(
                                  "$score  \$",
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontWeight: FontWeight.bold,
                                    fontSize:
                                        MediaQuery.of(context).size.width *
                                            0.04,
                                  ),
                                ),
                              ),
                            ),
                            Padding(
                              padding:
                                  const EdgeInsets.symmetric(vertical: 50.0),
                              child: Center(
                                child: Text(
                                  "questnbr".tr + " $nbquestion".tr,
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                    fontSize:
                                        MediaQuery.of(context).size.width *
                                            0.04,
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                              ),
                            ),
                          ],
                        ),
                        InkWell(
                          onTap: () => showResul(false),
                          child: Container(
                            height: MediaQuery.of(context).size.height * 0.07,
                            width: MediaQuery.of(context).size.width * 0.25,
                            decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(30.0),
                                border: Border.all(
                                  color: Colors.black,
                                  width: 2.0,
                                )),
                            child: Center(
                              child: Text(
                                "nsihab".tr,
                                style: TextStyle(
                                  color: Colors.black,
                                  fontWeight: FontWeight.bold,
                                  fontSize:
                                      MediaQuery.of(context).size.width * 0.04,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  CircularStepProgressIndicator(
                    totalSteps: 30,
                    currentStep: 30 - countdown,
                    stepSize: 8,
                    selectedColor: _progressColor,
                    unselectedColor: Colors.white,
                    padding: math.pi / 80,
                    width: 70,
                    height: 70,
                    child: Center(
                      child: Text(
                        "$countdown",
                        style: TextStyle(
                            fontSize: MediaQuery.of(context).size.width * 0.06,
                            color: Colors.white,
                            fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                  // السؤال
                  Padding(
                      padding: const EdgeInsets.all(20),
                      child: Center(
                        child: Text(
                          _question.question.tr,
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: MediaQuery.of(context).size.width * 0.04,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      )),
                  // الإجابات
                  ..._question.answers.asMap().entries.map((entry) {
                    int index = entry.key;
                    String answer = entry.value.tr;
                    String correctAnswer = _question.correctAnswer.tr;

                    List<String> answers =
                        _question.answers.map((key) => key.tr).toList();

                    return Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          // ignore: deprecated_member_use
                          backgroundColor: selectedAnswer != -1
                              ? (isAnswered &&
                                      index == answers.indexOf(correctAnswer)
                                  ? (isCorrectAnswered
                                      ? Colors.green
                                      : (index == selectedAnswer
                                          ? Colors.yellow
                                          : Colors.transparent))
                                  : (index == selectedAnswer
                                      ? Colors.yellow
                                      : Colors.transparent))
                              : Colors.transparent,
                          fixedSize: Size(
                              MediaQuery.of(context).size.width * 0.9,
                              MediaQuery.of(context).size.height *
                                  0.07), // Set the width and height of the button
                          shape: RoundedRectangleBorder(
                            borderRadius:
                                BorderRadius.circular(30), // Set border radius
                            side: const BorderSide(
                                color: Colors.white,
                                width: 2.0), // Set border color and width
                          ),
                        ),
                        onPressed: () {
                          click || answer.tr == ''
                              ? null
                              : setState(() {
                                  stopTimer();
                                  selectedAnswer = index;

                                  isAnswered = true;
                                  // Delay changing the pressed button color to yellow
                                  Future.delayed(const Duration(seconds: 3),
                                      () {
                                        StopMusic();
                                        playMusic2();

                                    // Change the color of the correct answer to green
                                    setState(() {
                                      isCorrectAnswered = true;
                                    });
                                    // Delay displaying the result
                                    Future.delayed(const Duration(seconds: 3),
                                        () {
                                      showResul(answer.tr ==
                                          _question.correctAnswer.tr);
                                    });
                                  });
                                  click = true;
                                });
                        },
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Text(
                                "${index + 1}.", // Numbering the answers
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize:
                                      MediaQuery.of(context).size.width * 0.04,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            Text(
                              answer.tr,
                              style: TextStyle(
                                color: Colors.white,
                                fontSize:
                                    MediaQuery.of(context).size.width * 0.04,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  }).toList(),

                  // ... الكود الحالي ...

                  // ... الكود الحالي ...
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  void use5050Lifeline() {
    setState(() {
      is5050Used = true;
      List<int> indicesToRemove = [];

      for (int i = 0; i < _question.answers.length; i++) {
        if (_question.correctAnswer.tr != _question.answers[i].tr) {
          indicesToRemove.add(i);
        }
      }

      // Ensure at least two wrong answers are present before shuffling
      if (indicesToRemove.length < 2) {
        return;
      }

      // Shuffle and remove only two answers
      indicesToRemove.shuffle();
      indicesToRemove = indicesToRemove.sublist(0, 2);

      // Set removed answers to empty string
      // ignore: avoid_function_literals_in_foreach_calls
      indicesToRemove.forEach((index) {
        _question.answers[index] = '';
      });
    });
  }

  // ignore: non_constant_identifier_names
  void Audiencefunction() {
    setState(() {
      audience = true;
    });
    // Assigner les pourcentages corrects directement
    int correctAnswerPercentage = Random().nextInt(30) + 70; // 70 à 100
    int remainingPercentage = 100 - correctAnswerPercentage;

    String correctAnswer = _question.correctAnswer.tr;
    List<String> answers = _question.answers.map((key) => key.tr).toList();

    // Créer une liste avec les nombres et leurs pourcentages attribués
    List<Map<String, dynamic>> answerPercentages = List.generate(
      _question.answers.length,
      (index) {
        int percentage;
        if (index == answers.indexOf(correctAnswer)) {
          percentage = correctAnswerPercentage;
        } else {
          // Assigner les pourcentages restants aux réponses incorrectes
          percentage = Random().nextInt(remainingPercentage + 1);
          remainingPercentage -= percentage;
        }
        return {
          'number': index + 1,
          'percentage': percentage,
        };
      },
    );

    // Trier la liste dans l'ordre décroissant des pourcentages
    answerPercentages.sort((a, b) => a['number'].compareTo(b['number']));

    // Afficher les résultats dans une boîte de dialogue d'alerte
// Display the results in an alert dialog
    showDialog(
      barrierDismissible: false,
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Center(
            child: Text(
              'resultvot'.tr,
              style: TextStyle(
                  fontSize: MediaQuery.of(context).size.width * 0.04,
                  color: Colors.black,
                  fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  for (int i = 0; i < answerPercentages.length; i++)
                    Padding(
                      padding: const EdgeInsets.all(4.0),
                      child: Text(
                        '${answerPercentages[i]['percentage']}%'.tr,
                        style: TextStyle(
                            fontSize: MediaQuery.of(context).size.width * 0.04,
                            color: Colors.black,
                            fontWeight: FontWeight.bold),
                      ),
                    )
                ],
              ),
              SizedBox(
                height: MediaQuery.of(context).size.height * 0.3,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    for (int i = 0; i < answerPercentages.length; i++)
                      Padding(
                        padding: const EdgeInsets.all(4.0),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            // Display results as columns
                            Container(
                              height:
                                  1.0 * answerPercentages[i]['percentage'] + 1,
                              width: 20.0,
                              color: Colors.blue, // You can customize the color
                            ),
                          ],
                        ),
                      ),
                  ],
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  for (int i = 0; i < answerPercentages.length; i++)
                    Padding(
                      padding: const EdgeInsets.all(4.0),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          const SizedBox(height: 8),
                          Text(
                            '${answerPercentages[i]['number']}'.tr,
                            style: TextStyle(
                                fontSize:
                                    MediaQuery.of(context).size.width * 0.04,
                                color: Colors.black,
                                fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                    ),
                ],
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Center(
                child: Text(
                  'frm'.tr,
                  style: TextStyle(
                      fontSize: MediaQuery.of(context).size.width * 0.04,
                      color: Colors.black,
                      fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  void usePhoneAFriend() {
    setState(() {
      isPhoneAFriend = true;
    });

    String correctAnswer = _question.correctAnswer.tr;
    List<String> answers = _question.answers.map((key) => key.tr).toList();

    int correctAnswerIndex = answers.indexOf(correctAnswer) + 1;

    showDialog(
      barrierDismissible: false,
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Center(
            child: Text(
              'resultamis'.tr,
              style: TextStyle(
                  fontSize: MediaQuery.of(context).size.width * 0.04,
                  color: Colors.black,
                  fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Center(
                  child: Text('$correctAnswerIndex',
                      style: TextStyle(
                          fontSize: MediaQuery.of(context).size.width * 0.04,
                          color: Colors.black,
                          fontWeight: FontWeight.bold))),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Center(
                child: Text(
                  'frm'.tr,
                  style: TextStyle(
                      fontSize: MediaQuery.of(context).size.width * 0.04,
                      color: Colors.black,
                      fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  int generateRandomNumberExcluding(List exclusions, int min, int max) {
    Random random = Random();
    int randomNumber;

    do {
      randomNumber = random.nextInt(max - min + 1) + min;
    } while (exclusions.contains(randomNumber));

    return randomNumber;
  }

  void navigateToNextQuestion() {
    nbquestion = nbquestion + 1;
    // تحقق مما إذا كان هناك سؤال تالي
    if (listes.length < Questions.questions.length) {
      int randomNumber = 0;

      randomNumber = generateRandomNumberExcluding(listes, 0, 93);

      if (listes.length < Questions.questions.length) {
        listes.add(randomNumber);
        Question nextQuestion = Questions.questions[randomNumber];
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => QuestionScreen(
              question: nextQuestion,
              Is5050Used: is5050Used,
              Audience: audience,
              IsPhoneAFriend: isPhoneAFriend,
              Scor: score,
              Nbquestion: nbquestion,
              Listes: listes,
            ),
          ),
        );
      } else {
        // إذا كنت قد وصلت إلى السؤال الأخير، يمكنك فعل شيء آخر أو الانتقال إلى الصفحة الرئيسية
        goToHomeScreen();
      }
    } else {
      // إذا كنت قد وصلت إلى السؤال الأخير، يمكنك فعل شيء آخر أو الانتقال إلى الصفحة الرئيسية
      goToHomeScreen();
    }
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
            if (_numInterstitialLoadAttempts < maxFailedLoadAttempt3) {
              _createInterstitialAd();
            }
          },
        ));
  }


 void _showInterstitialAd() {
    if (_interstitialAd == null) {
      // ignore: avoid_print
      print('Warning: attempt to show interstitial before loaded.');
      return;
    }
    _interstitialAd!.fullScreenContentCallback = FullScreenContentCallback(
      onAdShowedFullScreenContent: (InterstitialAd ad) =>
          // ignore: avoid_print
          print('ad onAdShowedFullScreenContent.'),
      onAdDismissedFullScreenContent: (InterstitialAd ad) {
        // ignore: avoid_print
        print('$ad onAdDismissedFullScreenContent.');
        ad.dispose();
        _createInterstitialAd();
      },
      onAdFailedToShowFullScreenContent: (InterstitialAd ad, AdError error) {
        // ignore: avoid_print
        print('$ad onAdFailedToShowFullScreenContent: $error');
        ad.dispose();
        _createInterstitialAd();
      },
    );
    _interstitialAd!.show();
    _interstitialAd = null;
     Navigator.pushReplacement(
            context,
            MaterialPageRoute(
                builder: (context) =>  const HomeScreen()),
          );
  }
}
