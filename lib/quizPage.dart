//ma version erreur google
import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:generateur_mdp/auth/login.dart';
import 'package:generateur_mdp/config/appColors.dart';
import 'package:generateur_mdp/main.dart';
import 'package:generateur_mdp/model/inactive.dart';
import 'package:generateur_mdp/model/quizModel.dart';
import 'package:generateur_mdp/questions.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:shared_preferences/shared_preferences.dart';

class QuizPage extends StatefulWidget {
  @override
  _QuizPageState createState() => _QuizPageState();
}

final colorScheme = ColorScheme.fromSeed(seedColor: Color(0xFF007BFF));

class _QuizPageState extends State<QuizPage> with RouteAware {
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    routeObserver.subscribe(this, ModalRoute.of(context)!);
    InactivityHandler().startTimer(context);
  }

  @override
  void dispose() {
    routeObserver.unsubscribe(this);
    InactivityHandler().stopTimer();
    _resetInactivityTimer();
    super.dispose();
  }

  // Variables pour gérer le timer d'inactivité
  Timer? _inactivityTimer;
  // 5 minutes d'inactivité
  DateTime _lastActivityTime = DateTime.now();
  // Réinitialiser le timer à chaque interaction de l'utilisateur
  void _resetInactivityTimer() {
    _lastActivityTime = DateTime.now();
    _inactivityTimer?.cancel(); // Annule le timer existant
    _startInactivityTimer(); // Redémarre le timer à chaque interaction
  }

  void _startInactivityTimer() {
    _inactivityTimer = Timer(Duration(minutes: 3), _checkInactivity);
  }

  void _checkInactivity() {
    if (DateTime.now().difference(_lastActivityTime) >= Duration(minutes: 3)) {
      _redirectToLogin();
    } else {
      _startInactivityTimer(); // Redémarre le timer si l'utilisateur est encore actif
    }
  }

  void _redirectToLogin() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setBool('isLoggedIn', false);
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => LoginScreen()),
    );
  }

  int currentQuestionIndex = 0;
  int scoreCorrect = 0;
  int scoreIncorrect = 0;
  bool answered = false;
  int? selectedOption;
  List<QuestionQuiz> shuffledQuestions = [];


  late BannerAd _bannerAd;
  bool _isAdLoaded = false;

  @override
  void initState() {
    super.initState();
    InactivityHandler().stopTimer();
    _loadBannerAd();
    print("timer stop");
    shuffleQuestions(); // Mélange les questions au début
  }

  void shuffleQuestions() {
    shuffledQuestions = List.from(questions)
      ..shuffle(); // Crée une copie mélangée des questions
  }

  void checkAnswer(int index) {
    setState(() {
      answered = true;
      selectedOption = index;
      if (index == shuffledQuestions[currentQuestionIndex].correctAnswerIndex) {
        scoreCorrect++;
      } else {
        scoreIncorrect++;
      }
    });
  }

  void nextQuestion() {
    setState(() {
      answered = false;
      selectedOption = null;
      if (currentQuestionIndex < shuffledQuestions.length - 1) {
        currentQuestionIndex++;
      } else {
        // Quiz terminé, affichez le score final
        showDialog(
          context: context,
          builder: (context) => AlertDialog(
            backgroundColor: colorScheme.primary,
            title: Text(
              "Quiz Terminé!",
              style: TextStyle(color: AppColors.Secon),
            ),
            content: Text(
              "Bonnes réponses : $scoreCorrect\nMauvaises réponses : $scoreIncorrect",
              style: TextStyle(color: AppColors.Secon),
            ),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.of(context).pop();
                  resetQuiz();
                },
                child: Text(
                  "Recommencer",
                  style: TextStyle(color: AppColors.Secon),
                ),
              ),
            ],
          ),
        );
      }
    });
  }

  void resetQuiz() {
    setState(() {
      currentQuestionIndex = 0;
      scoreCorrect = 0;
      scoreIncorrect = 0;
      answered = false;
      selectedOption = null;
      shuffleQuestions(); // Mélange les questions lors du reset
    });
  }

final adUnitId = Platform.isAndroid
    ? 'ca-app-pub-2953223334752152/2278230890'
    : 'ca-app-pub-3940256099942544/2435281174';
    final adtest = 'ca-app-pub-3940256099942544/6300978111';


void _loadBannerAd() async {
  final size = await AdSize.getCurrentOrientationAnchoredAdaptiveBannerAdSize(
      MediaQuery.sizeOf(context).width.truncate());

  // Assurez-vous que 'size' n'est pas null
  if (size != null) {
    _bannerAd = BannerAd(
      adUnitId: adtest, // Assurez-vous que adUnitId est défini
      size: size,
      request: AdRequest(),
      listener: BannerAdListener(
        onAdLoaded: (_) {
          setState(() {
            _isAdLoaded = true;
            print("object cc");
          });
        },
        onAdFailedToLoad: (ad, error) {
          ad.dispose();
          print('Erreur de chargement de la bannière : $error');
        },
      ),
    );

    _bannerAd.load();
  } else {
    print('Erreur : la taille de l\'annonce est nulle.');
  }
}



  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        // Réinitialisez le timer d'inactivité à chaque interaction
        setState(() {
          _resetInactivityTimer();
          print("timer annuler quiz");
        });
        InactivityHandler().userInteraction(context);
      },
      onPanUpdate: (details) {
        InactivityHandler().userInteraction(context);
        setState(() {
          _resetInactivityTimer();
          print("timer annuler quiz scrol");
        });
      },
      child: Scaffold(
        appBar: AppBar(title: Text("Quiz")),
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
            if (_isAdLoaded)
              SizedBox(
                height: _bannerAd.size.height.toDouble(),
                width: _bannerAd.size.width.toDouble(),
                child: AdWidget(ad: _bannerAd),
              ),
            SizedBox(height: 20),
                Center(child: Image.asset("assets/quiz.png", height: 200)),
                Center(
                  child: Text(
                    "Question ${currentQuestionIndex + 1}/${shuffledQuestions.length}",
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                ),
                SizedBox(height: 20),
                Center(
                  child: Text(
                    shuffledQuestions[currentQuestionIndex].question,
                    style: TextStyle(fontSize: 18),
                    textAlign: TextAlign.center,
                  ),
                ),
                SizedBox(height: 20),
                Column(
                  children: List.generate(
                    shuffledQuestions[currentQuestionIndex].options.length,
                    (index) => GestureDetector(
                      //  onTap: answered ? null : () => checkAnswer(index),
                      onTap: answered
                          ? null
                          : () => {
                                checkAnswer(index),
                                InactivityHandler().userInteraction(context),
                                setState(() {
                                  _resetInactivityTimer();
                                  print("timer annuler quiz quest");
                                })
                              },

                      child: Container(
                        width: double.infinity,
                        padding: EdgeInsets.symmetric(vertical: 12),
                        margin: EdgeInsets.symmetric(vertical: 5),
                        decoration: BoxDecoration(
                          color: answered
                              ? (index ==
                                      shuffledQuestions[currentQuestionIndex]
                                          .correctAnswerIndex
                                  ? Colors.green
                                  : (index == selectedOption
                                      ? Colors.red
                                      : AppColors.Ter))
                              : colorScheme.primary,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Center(
                          child: Text(
                            shuffledQuestions[currentQuestionIndex]
                                .options[index],
                            textAlign: TextAlign.center,
                            style: TextStyle(color: Colors.white, fontSize: 16),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                if (answered)
                  Center(
                    child: Padding(
                      padding: const EdgeInsets.only(top: 20),
                      child: ElevatedButton(
                        onPressed: nextQuestion,
                        child: Text("Suivant",
                            style: TextStyle(
                              fontSize: 18,
                            )),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
