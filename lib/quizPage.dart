import 'dart:async';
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
  int selectedDifficulty = -1; // -1: Pas de niveau sélectionné, 0: Facile, 1: Moyen, 2: Difficile
  List<QuestionQuiz> currentQuestions = [];
  int currentQuestionIndex = 0;
  int scoreCorrect = 0;
  int scoreIncorrect = 0;
  bool answered = false;
  int? selectedOption;
  late BannerAd _bannerAd;
  bool _isAdLoaded = false;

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
    super.dispose();
  }

  // Variables pour gérer le timer d'inactivité
  Timer? _inactivityTimer;
  DateTime _lastActivityTime = DateTime.now();

  void _resetInactivityTimer() {
    _lastActivityTime = DateTime.now();
    _inactivityTimer?.cancel();
    _startInactivityTimer();
  }

  void _startInactivityTimer() {
    _inactivityTimer = Timer(Duration(minutes: 3), _checkInactivity);
  }

  void _checkInactivity() {
    if (DateTime.now().difference(_lastActivityTime) >= Duration(minutes: 3)) {
      _redirectToLogin();
    } else {
      _startInactivityTimer();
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

  @override
  void initState() {
    super.initState();
    InactivityHandler().stopTimer();
    _loadBannerAd();
  }

// final adUnitId = 'ca-app-pub-2953223334752152/1568308517';//reel
   final adUnitId = 'ca-app-pub-3940256099942544/2435281174';//test
  void _loadBannerAd() async {
    // final size = await AdSize.getCurrentOrientationAnchoredAdaptiveBannerAdSize(
    //     MediaQuery.sizeOf(context).width.truncate());

    // if (size != null) {
    //   _bannerAd = BannerAd(
    //    // adUnitId: 'ca-app-pub-2953223334752152/1568308517',//reel
    //     adUnitId:'ca-app-pub-3940256099942544/2435281174',//test
    //     size: size,
    //     request: AdRequest(),
    //     listener: BannerAdListener(
    //       onAdLoaded: (_) {
    //         setState(() {
    //           _isAdLoaded = true;
    //         });
    //       },
    //       onAdFailedToLoad: (ad, error) {
    //         ad.dispose();
    //         print('Erreur de chargement de la bannière : $error');
    //          // Recharger après 30 secondes en cas d'échec
    //       Future.delayed(Duration(seconds: 30), _loadBannerAd);
    //       },
    //     ),
    //   );

    //   _bannerAd.load();
    // } else {
    //   print('Erreur : la taille de l\'annonce est nulle.');
    // }

     
    WidgetsBinding.instance.addPostFrameCallback((_) {
  final size = AdSize.banner; // Taille par défaut
  _bannerAd = BannerAd(
    adUnitId: adUnitId,
    size: size,
    request: AdRequest(),
    listener: BannerAdListener(
      onAdLoaded: (_) {
        setState(() {
          _isAdLoaded = true;
          print("barnierre affichee");
        });
      },
      onAdFailedToLoad: (ad, error) {
        ad.dispose();
        print('Erreur de chargement de la bannière : $error');
        Future.delayed(Duration(seconds: 30), _loadBannerAd);
      },
    ),
  );

  _bannerAd.load();
});
  }

  void startQuiz(int difficulty) {
    setState(() {
      selectedDifficulty = difficulty;
      currentQuestions = _getQuestionsByDifficulty(difficulty);
      currentQuestionIndex = 0;
      scoreCorrect = 0;
      scoreIncorrect = 0;
      answered = false;
    });
  }

  List<QuestionQuiz> _getQuestionsByDifficulty(int difficulty) {
    switch (difficulty) {
      case 0: // Facile
        return questions.where((q) => q.difficulty == 'facile').toList();
      case 1: // Moyen
        return questions.where((q) => q.difficulty == 'moyen').toList();
      case 2: // Difficile
        return questions.where((q) => q.difficulty == 'difficile').toList();
      default:
        return [];
    }
  }

  void checkAnswer(int index) {
    setState(() {
      answered = true;
      selectedOption = index;
      if (index == currentQuestions[currentQuestionIndex].correctAnswerIndex) {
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
      if (currentQuestionIndex < currentQuestions.length - 1) {
        currentQuestionIndex++;
      } else {
        // Quiz terminé, vérifiez si toutes les réponses sont correctes
        if (scoreCorrect == currentQuestions.length) {
          _showCompletionDialog(true);
        } else {
          _showCompletionDialog(false);
        }
      }
    });
  }

  void _showCompletionDialog(bool completed) {
    String title = completed ? "Bravo!" : "Quiz Terminé!";
    String content = completed
        ? "Vous avez répondu correctement à toutes les questions!\nBadge obtenu : ${_assignBadge(selectedDifficulty)}"
        : "Vous n'avez pas répondu correctement à toutes les questions.\nVeuillez recommencer le même niveau.";

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: colorScheme.primary,
        title: Text(
          title,
          style: TextStyle(color: AppColors.Secon),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              content,
              style: TextStyle(color: AppColors.Secon),
            ),
            SizedBox(height: 20),
            Text(
              "Bonnes réponses : $scoreCorrect\nMauvaises réponses : $scoreIncorrect",
              style: TextStyle(color: AppColors.Secon),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              if (completed) {
                startQuiz(selectedDifficulty); // Redémarre le quiz
              } else {
                // Recommencer le même niveau
                currentQuestionIndex = 0;
                scoreCorrect = 0;
                scoreIncorrect = 0;
                answered = false;
              }
            },
            child: Text(
              completed ? "Recommencer" : "Essayer à nouveau",
              style: TextStyle(color: AppColors.Secon),
            ),
          ),
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              _showDifficultySelection(); // Montre la sélection de difficulté
            },
            child: Text(
              "Choisir un autre niveau",
              style: TextStyle(color: AppColors.Secon),
            ),
          ),
        ],
      ),
    );
  }

  String _assignBadge(int difficulty) {
    String badge;
    switch (difficulty) {
      case 0:
        badge = "Badge de Novice";
        break;
      case 1:
        badge = "Badge de Compétent";
        break;
      case 2:
        badge = "Badge d'Expert";
        break;
      default:
        badge = "Aucun badge";
    }
    return badge; // Renvoie le badge
  }

  void _showDifficultySelection() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text("Choisissez un niveau de difficulté"),
        content: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            ElevatedButton(
              onPressed: () {
                Navigator.of(context).pop();
                startQuiz(0); // Facile
              },
              child: Text("Facile"),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.of(context).pop();
                startQuiz(1); // Moyen
              },
              child: Text("Moyen"),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.of(context).pop();
                startQuiz(2); // Difficile
              },
              child: Text("Difficile"),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        // Réinitialisez le timer d'inactivité à chaque interaction
        setState(() {
          _resetInactivityTimer();
          print("toucher");
        });
        InactivityHandler().userInteraction(context);
      },
      onPanUpdate: (details) { 
        InactivityHandler().userInteraction(context);
        setState(() {
          _resetInactivityTimer();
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
                if (currentQuestions.isEmpty)
                  Column(
                    children: [
                      Text(
                        "Choisissez un niveau de difficulté",
                        style: TextStyle(fontSize: 24),
                        textAlign: TextAlign.center,
                      ),
                      SizedBox(height: 20),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          ElevatedButton(
                            onPressed: () => startQuiz(0),
                            child: Text("Facile"),
                          ),
                          ElevatedButton(
                            onPressed: () => startQuiz(1),
                            child: Text("Moyen"),
                          ),
                          ElevatedButton(
                            onPressed: () => startQuiz(2),
                            child: Text("Difficile"),
                          ),
                        ],
                      ),
                    ],
                  )
                else ...[
                  Center(
                    child: Text(
                      "Question ${currentQuestionIndex + 1}/${currentQuestions.length}",
                      style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                    ),
                  ),
                  SizedBox(height: 20),
                  Center(
                    child: Text(
                      currentQuestions[currentQuestionIndex].question,
                      style: TextStyle(fontSize: 18),
                      textAlign: TextAlign.center,
                    ),
                  ),
                  SizedBox(height: 20),
                  Column(
                    children: List.generate(
                      currentQuestions[currentQuestionIndex].options.length,
                      (index) => GestureDetector(
                        onTap: answered
                            ? null
                            : () => {
                                  checkAnswer(index),
                                  _resetInactivityTimer(),
                                },
                        child: Container(
                          width: double.infinity,
                          padding: EdgeInsets.symmetric(vertical: 12),
                          margin: EdgeInsets.symmetric(vertical: 5),
                          decoration: BoxDecoration(
                            color: answered
                                ? (index == currentQuestions[currentQuestionIndex].correctAnswerIndex
                                    ? Colors.green
                                    : (index == selectedOption ? Colors.red : AppColors.Ter))
                                : colorScheme.primary,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Center(
                            child: Text(
                              currentQuestions[currentQuestionIndex].options[index],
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
                          child: Text("Suivant", style: TextStyle(fontSize: 18)),
                        ),
                      ),
                    ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
