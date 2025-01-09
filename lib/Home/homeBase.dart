/* import 'package:flutter/material.dart';
import 'package:generateur_mdp/Home/quotesCarousel.dart';
import 'package:generateur_mdp/Home/tips.dart';
import 'package:generateur_mdp/calculator.dart';
import 'package:generateur_mdp/categoryPass.dart';
import 'package:generateur_mdp/config/appColors.dart';
import 'package:generateur_mdp/quizPage.dart';
import 'package:generateur_mdp/savoir.dart';
import 'package:generateur_mdp/show.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';

class HomePage1 extends StatefulWidget {
  @override
  State<HomePage1> createState() => _HomePage1State();
}

final colorScheme = ColorScheme.fromSeed(seedColor: Color(0xFF007BFF));

class _HomePage1State extends State<HomePage1> {
  late BannerAd _bannerAd;

  bool _isBannerAdReady = false;

  InterstitialAd? _interstitialAd;

  bool _isInterstitialAdReady = false;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    //  _loadInterstitialAd();
  }

  void _loadInterstitialAd() {
    InterstitialAd.load(
      adUnitId: 'ca-app-pub-3940256099942544/1033173712', // pour le test
      //  adUnitId: 'ca-app-pub-2953223334752152/1287081458', // Remplacez par votre ID interstitiel
      request: AdRequest(),
      adLoadCallback: InterstitialAdLoadCallback(
        onAdLoaded: (InterstitialAd ad) {
          _interstitialAd = ad;
          _isInterstitialAdReady = true;
          _showInterstitialAd(); // Afficher la pub dès qu'elle est prête
        },
        onAdFailedToLoad: (LoadAdError error) {
          print(
              'Échec du chargement d\'une annonce interstitielle: ${error.message}');
          _isInterstitialAdReady = false;
        },
      ),
    );
  }

  // Fonction pour afficher l'interstitiel/ Mode reel
  /*  void _showInterstitialAd() {
    if (_isInterstitialAdReady) {
      _interstitialAd?.show();
    } else {
      print('L\'annonce interstitielle n\'est pas encore prête');
    }
  }   */

  //mode test
  void _showInterstitialAd() {
    if (_isInterstitialAdReady && _interstitialAd != null) {
      _interstitialAd?.show();
      _interstitialAd = null; // Réinitialiser après affichage
      _isInterstitialAdReady = false; // Recharger l'annonce après affichage
    }
  }

  /*   // Fonction pour charger la bannière publicitaire
  void _loadBannerAd() {
    _bannerAd = BannerAd(
      adUnitId: 'ca-app-pub-YOUR-BANNER-AD-UNIT-ID', // Remplacez par votre ID de bannière
      request: AdRequest(),
      size: AdSize.banner,
      listener: BannerAdListener(
        onAdLoaded: (Ad ad) {
          setState(() {
            _isBannerAdReady = true;
          });
        },
        onAdFailedToLoad: (Ad ad, LoadAdError error) {
          print('Failed to load a banner ad: ${error.message}');
          _isBannerAdReady = false;
          ad.dispose();
        },
      ),
    );
    _bannerAd.load();
  } */

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: colorScheme.primary,
      appBar: AppBar(
        title: Text("Bienvenue sur KôKôRô"),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Statistiques sur la cybersécurité
            Card(
              color: Colors.purple[50],
              margin: EdgeInsets.only(bottom: 16),
              child: Padding(
                padding: EdgeInsets.fromLTRB(16, 5, 16, 5),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Statistiques sur la cybersécurité",
                      style:
                          TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    SizedBox(height: 5),
                    Text(
                        "80% des utilisateurs utilisent des mots de passe faibles."),
                    SizedBox(height: 4),
                    Text("40% ne changent jamais leur mot de passe."),
                  ],
                ),
              ),
            ),
            SecurityTipCard(),
            QuotesCarousel(),
            SizedBox(
              height: 10,
            ),
            // Citation du jour

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Card(
                  elevation: 8,
                  color: AppColors.Secon,
                  child: Container(
                    height:
                        137, // Gardez cette hauteur si vous voulez une taille fixe
                    width: 150,
                    child: Column(
                      children: [
                        ListTile(
                          //    leading: Icon(Icons.quiz, color: Colors.orange),
                          title: Column(
                            children: [
                              SizedBox(
                                height: 5,
                              ),
                              Icon(Icons.lightbulb, color: Colors.yellow),
                              SizedBox(
                                height: 20,
                              ),
                              Text(
                                "Le saviez-vous ?",
                                // textAlign: TextAlign.center,
                              ),
                              SizedBox(
                                height: 5,
                              ),
                            ],
                          ),

                          /* subtitle: Text(
                            "Faits intéressants sur la sécurité en ligne.",
                            textAlign: TextAlign.center,
                          ), */

                          onTap: () {
                            // Ajouter la navigation vers le quiz
                            Navigator.of(context).push(
                              MaterialPageRoute(builder: (_) => Savoir()),
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                ),
                Card(
                  color: Colors.teal[100],
                  elevation: 8,
                  child: Container(
                    height:
                        137, // Gardez cette hauteur si vous voulez une taille fixe
                    width: 150,
                    child: Column(
                      children: [
                        ListTile(
                          //    leading: Icon(Icons.quiz, color: Colors.orange),
                          title: Column(
                            children: [
                              SizedBox(
                                height: 5,
                              ),
                              Icon(Icons.vpn_key, color: Colors.teal),
                              SizedBox(
                                height: 20,
                              ),
                              Text(
                                "Accéder au générateur de mots de passe",
                                textAlign: TextAlign.center,
                              )
                            ],
                          ),

                          onTap: () {
                            Navigator.of(context).push(MaterialPageRoute(
                                builder: (_) => HomeGenerator()));

                            // Ajouter la navigation vers le quiz
                          },
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Card(
                  elevation: 8,
                  color: AppColors.Secon,
                  child: Container(
                    height:
                        137, // Gardez cette hauteur si vous voulez une taille fixe
                    width: 150,
                    child: Column(
                      children: [
                        ListTile(
                          //    leading: Icon(Icons.quiz, color: Colors.orange),
                          title: Column(
                            children: [
                              SizedBox(
                                height: 5,
                              ),
                              Icon(Icons.quiz, color: Colors.orange),
                              SizedBox(
                                height: 20,
                              ),
                              Text(
                                "Quiz : Êtes-vous un expert en sécurité ?",
                                textAlign: TextAlign.center,
                              ),
                            ],
                          ),

                          onTap: () {
                            // Ajouter la navigation vers le quiz
                            Navigator.of(context).push(
                              MaterialPageRoute(builder: (_) => QuizPage()),
                            );
                            /*  Navigator.of(context).push(
                              MaterialPageRoute(builder: (_) => HomeScreen()),
                            ); */
                          },
                        ),
                      ],
                    ),
                  ),
                ),
                Card(
                  elevation: 8,
                  color: AppColors.Secon,
                  child: Container(
                    height:
                        137, // Gardez cette hauteur si vous voulez une taille fixe
                    width: 150,
                    child: Column(
                      children: [
                        ListTile(
                          //    leading: Icon(Icons.quiz, color: Colors.orange),
                          title: Column(
                            children: [
                              SizedBox(
                                height: 5,
                              ),
                              Icon(Icons.security, color: Colors.blueAccent),
                              SizedBox(
                                height: 20,
                              ),
                              Text(
                                "Calculateur de force de mot de passe",
                                textAlign: TextAlign.center,
                              )
                            ],
                          ),

                          onTap: () {
                            Navigator.of(context).push(
                              MaterialPageRoute(
                                  builder: (_) => PasswordStrengthCalculator()),
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
} */

import 'package:flutter/material.dart';
import 'package:generateur_mdp/Home/quotesCarousel.dart';
import 'package:generateur_mdp/Home/tips.dart';
import 'package:generateur_mdp/calculator.dart';
import 'package:generateur_mdp/categoryPass.dart';
import 'package:generateur_mdp/config/appColors.dart';
import 'package:generateur_mdp/quizPage.dart';
import 'package:generateur_mdp/savoir.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:marquee/marquee.dart';

class HomePage1 extends StatefulWidget {
  @override
  State<HomePage1> createState() => _HomePage1State();
}

final colorScheme = ColorScheme.fromSeed(seedColor: Color(0xFF007BFF));

class _HomePage1State extends State<HomePage1> {
  late BannerAd _bannerAd;

  bool _isBannerAdReady = false;

  InterstitialAd? _interstitialAd;

  bool _isInterstitialAdReady = false;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    //  _loadInterstitialAd();
  }

  void _loadInterstitialAd() {
    InterstitialAd.load(
      adUnitId: 'ca-app-pub-3940256099942544/1033173712', // pour le test
      //  adUnitId: 'ca-app-pub-2953223334752152/1287081458', // Remplacez par votre ID interstitiel
      request: AdRequest(),
      adLoadCallback: InterstitialAdLoadCallback(
        onAdLoaded: (InterstitialAd ad) {
          _interstitialAd = ad;
          _isInterstitialAdReady = true;
          _showInterstitialAd(); // Afficher la pub dès qu'elle est prête
        },
        onAdFailedToLoad: (LoadAdError error) {
          print(
              'Échec du chargement d\'une annonce interstitielle: ${error.message}');
          _isInterstitialAdReady = false;
        },
      ),
    );
  }

  // Fonction pour afficher l'interstitiel/ Mode reel
  /*  void _showInterstitialAd() {
    if (_isInterstitialAdReady) {
      _interstitialAd?.show();
    } else {
      print('L\'annonce interstitielle n\'est pas encore prête');
    }
  }   */

  //mode test
  void _showInterstitialAd() {
    if (_isInterstitialAdReady && _interstitialAd != null) {
      _interstitialAd?.show();
      _interstitialAd = null; // Réinitialiser après affichage
      _isInterstitialAdReady = false; // Recharger l'annonce après affichage
    }
  }

  /*   // Fonction pour charger la bannière publicitaire
  void _loadBannerAd() {
    _bannerAd = BannerAd(
      adUnitId: 'ca-app-pub-YOUR-BANNER-AD-UNIT-ID', // Remplacez par votre ID de bannière
      request: AdRequest(),
      size: AdSize.banner,
      listener: BannerAdListener(
        onAdLoaded: (Ad ad) {
          setState(() {
            _isBannerAdReady = true;
          });
        },
        onAdFailedToLoad: (Ad ad, LoadAdError error) {
          print('Failed to load a banner ad: ${error.message}');
          _isBannerAdReady = false;
          ad.dispose();
        },
      ),
    );
    _bannerAd.load();
  } */

  // New reusable card widget
  Widget buildCard({
    required IconData icon,
    required String title,
    required Color color,
    required Color colorI,
    required VoidCallback onTap,
  }) {
    return Card(
      elevation: 8,
      color: color,
      child: Container(
        height: 137, // Fixed height for consistency
        width: 150,
        child: Column(
          children: [
            ListTile(
              title: Column(
                children: [
                  SizedBox(height: 5),
                  Icon(icon, color: colorI),
                  SizedBox(height: 20),
                  Text(title, textAlign: TextAlign.center),
                  SizedBox(height: 5),
                ],
              ),
              onTap: onTap,
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: colorScheme.primary,
      appBar: AppBar(
        title: Text("Bienvenue sur KôKôRô"),
        centerTitle: true,
        automaticallyImplyLeading: false,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          //crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Statistiques sur la cybersécurité
// Marquee(
//             text: 'Bienvenue sur notre application ! Profitez de nos fonctionnalités innovantes 🎉',
//             style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//             scrollAxis: Axis.horizontal, // Défilement horizontal
//             crossAxisAlignment: CrossAxisAlignment.center,
//             blankSpace: 50.0, // Espace vide entre les boucles
//             velocity: 50.0, // Vitesse du défilement
//             pauseAfterRound: Duration(seconds: 1), // Pause après chaque boucle
//             startPadding: 10.0,
//             accelerationDuration: Duration(seconds: 1),
//             accelerationCurve: Curves.linear,
//             decelerationDuration: Duration(milliseconds: 500),
//             decelerationCurve: Curves.easeOut,
//           ),

// Marquee(
//   text: 'There once was a boy who told this story about a boy: "',
// ),
            SecurityTipCard(),
            QuotesCarousel(),
            SizedBox(height: 10),

            // Cards Section
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                buildCard(
                  icon: Icons.lightbulb,
                  title: "Le saviez-vous ?",
                  color: Colors.white,
                  onTap: () {
                    Navigator.of(context)
                        .push(MaterialPageRoute(builder: (_) => Savoir()));
                  },
                  colorI: Colors.yellow,
                ),
                buildCard(
                  icon: Icons.vpn_key,
                  title: "Mots de passe sécurisés pour vos comptes",
                  color: Colors.teal[100]!,
                  onTap: () {
                    Navigator.of(context).push(
                        MaterialPageRoute(builder: (_) => HomeGenerator()));
                  },
                  colorI: Colors.green,
                ),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                buildCard(
                  icon: Icons.quiz,
                  title: "Quiz : Êtes-vous un expert en sécurité ?",
                  color: Colors.white,
                  onTap: () {
                    Navigator.of(context)
                        .push(MaterialPageRoute(builder: (_) => QuizPage()));
                  },
                  colorI: Colors.orange,
                ),
                buildCard(
                  icon: Icons.security,
                  title: "Calculateur de force de mot de passe",
                  color: Colors.white,
                  onTap: () {
                    Navigator.of(context).push(MaterialPageRoute(
                        builder: (_) => PasswordStrengthCalculator()));
                  },
                  colorI: Colors.blueAccent,
                ),
              ],
            ),

            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Card(
                  color: Colors.purple[50],
                  margin: EdgeInsets.only(bottom: 16),
                  child: Padding(
                    padding: EdgeInsets.fromLTRB(16, 5, 16, 5),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Statistiques sur la cybersécurité",
                          style: TextStyle(
                              fontSize: 18, fontWeight: FontWeight.bold),
                        ),
                        SizedBox(height: 5),
                        Text(
                            "80% des utilisateurs ont des mots de passe faibles."),
                        SizedBox(height: 4),
                        Text("40% ne changent jamais leur mot de passe."),
                      ],
                    ),
                  ),
                ),
              ],
            ),


        

          ],
        ),
      ),
    );
  }
}
