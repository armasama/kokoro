// ignore_for_file: prefer_const_constructors, unused_element, sized_box_for_whitespace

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
import 'package:shared_preferences/shared_preferences.dart';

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
    loadUser();
  }

  String? nom, prenom;

  Future<void> loadUser() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      nom = prefs.getString('name');
      prenom = prefs.getString('lname');
    });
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
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text("Session active:",
                    style: TextStyle(
                        color: AppColors.Secon,
                        fontSize:18,
                        decoration: TextDecoration.underline)),
                         Text(" $nom $prenom",
                    style: TextStyle(
                        color: AppColors.Secon,
                         fontSize:18,
                       )),
              ],
            ),
            SizedBox(height: 20),
            Container(
              height: 20, // Définissez une hauteur explicite pour le conteneur
              //              decoration: BoxDecoration(
              //   color: Colors.black, // Couleur de fond de la bande déroulante
              //   borderRadius: BorderRadius.circular(10), // Bordures arrondies si nécessaire
              // ),
              child: Marquee(
                text:
                    'Statistiques sur la cybersécurité: 80% des utilisateurs ont des mots de passe faibles. 40% ne changent jamais leur mot de passe.',
                style: TextStyle(fontSize: 16, color: Colors.white),
                scrollAxis: Axis
                    .horizontal, // Assurez-vous que le texte défile horizontalement
                crossAxisAlignment:
                    CrossAxisAlignment.center, // Centre le texte verticalement
                blankSpace: 20.0, // Espace entre les répétitions
                velocity: 50.0, // Vitesse du défilement
                pauseAfterRound: Duration(seconds: 0), // Pause entre les cycles
                startPadding: 10.0, // Début du texte
                accelerationDuration:
                    Duration(seconds: 1), // Durée d'accélération
                accelerationCurve: Curves.linear,
                decelerationDuration:
                    Duration(milliseconds: 500), // Durée de décélération
                decelerationCurve: Curves.easeOut,
              ),
            ),
            SizedBox(height: 5),

            SecurityTipCard(),
            QuotesCarousel(),
            SizedBox(height: 10),

            // Cards Section
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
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
                  icon: Icons.lightbulb,
                  title: "Le saviez-vous ?",
                  color: Colors.white,
                  onTap: () {
                    Navigator.of(context)
                        .push(MaterialPageRoute(builder: (_) => Savoir()));
                  },
                  colorI: Colors.yellow,
                ),
              ],
            ),

            SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
