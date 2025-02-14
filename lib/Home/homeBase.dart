// ignore_for_file: prefer_const_constructors, unused_element, sized_box_for_whitespace

import 'dart:async';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:generateur_mdp/Home/quotesCarousel.dart';
import 'package:generateur_mdp/Home/tips.dart';
import 'package:generateur_mdp/calculator.dart';
import 'package:generateur_mdp/categoryPass.dart';
import 'package:generateur_mdp/config/appColors.dart';
import 'package:generateur_mdp/notif.dart';
import 'package:generateur_mdp/quizPage.dart';
import 'package:generateur_mdp/savoir.dart';
import 'package:generateur_mdp/theme.dart';
import 'package:generateur_mdp/theme_provider.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:marquee/marquee.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

class HomePage1 extends StatefulWidget {
  late final ThemeMode themeMode;
  @override
  State<HomePage1> createState() => _HomePage1State();
}

final colorScheme = ColorScheme.fromSeed(seedColor: Color(0xFF007BFF));

class _HomePage1State extends State<HomePage1> {
  late BannerAd _bannerAd;

  InterstitialAd? _interstitialAd;
  RewardedAd? _rewardedAd;
  bool _isInterstitialAdReady = false;

  bool _isAdLoaded = false;

  int _visitCount = 0; // Compteur de visites

  @override
  void initState() {
    super.initState();
    _loadInterstitialAd();
    loadUser();

    _loadBannerAd();
    _loadVisitCount(); // Charger le compteur de visites
    _loadRewardedAd();
  }

  String? nom, prenom;

  Future<void> loadUser() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      nom = prefs.getString('name');
      prenom = prefs.getString('lname');
    });
  }

  Future<void> _loadVisitCount() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      _visitCount =
          prefs.getInt('visitCount') ?? 0; // Récupérer le compteur de visites
      print("${_visitCount} le nombre de visite ");
    });
  }

  Future<void> _incrementVisitCount() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    _visitCount++;
    await prefs.setInt(
        'visitCount', _visitCount); // Enregistrer le compteur de visites
    if (_visitCount >= 2) {
      _showInterstitialAd(); // Afficher la publicité après 2 visites
      _visitCount = 0; // Réinitialiser le compteur après affichage
      await prefs.setInt(
          'visitCount', _visitCount); // Réinitialiser dans les préférences
    }
  }

//pub intertitiel
  void _loadInterstitialAd() {
    InterstitialAd.load(
      adUnitId: 'ca-app-pub-3940256099942544/1033173712', // pour le test
      // adUnitId: 'ca-app-pub-2953223334752152/1287081458', // reel
      request: AdRequest(),
      adLoadCallback: InterstitialAdLoadCallback(
        onAdLoaded: (InterstitialAd ad) {
          _interstitialAd = ad;
          _isInterstitialAdReady = true;

          // Écoutez l'événement de fermeture de l'annonce
          ad.fullScreenContentCallback = FullScreenContentCallback(
            onAdDismissedFullScreenContent: (InterstitialAd ad) {
              ad.dispose(); // Libérez les ressources de l'annonce
              _loadInterstitialAd(); // Chargez une nouvelle annonce
            },
          );
        },
        onAdFailedToLoad: (LoadAdError error) {
          print(
              'Échec du chargement d\'une annonce interstitielle: ${error.message}');
          _isInterstitialAdReady = false;

          // Essayez de recharger l'annonce après un délai
          Future.delayed(Duration(seconds: 5), () {
            _loadInterstitialAd();
          });
        },
      ),
    );
  }

// Fonction pour afficher l'interstitiel
  void _showInterstitialAd() {
    if (_isInterstitialAdReady) {
      _interstitialAd?.show();
    } else {
      print('L\'annonce interstitielle n\'est pas encore prête');
      // Vous pouvez également essayer de recharger l'annonce ici si nécessaire
      _loadInterstitialAd();
    }
  }

//pub barniere
  final adUnitId = Platform.isAndroid
      ? 'ca-app-pub-2953223334752152/2278230890'
      : 'ca-app-pub-3940256099942544/2435281174';

  void _loadBannerAd() async {
    final size = await AdSize.getCurrentOrientationAnchoredAdaptiveBannerAdSize(
        MediaQuery.sizeOf(context).width.truncate());

    // Assurez-vous que 'size' n'est pas null
    if (size != null) {
      _bannerAd = BannerAd(
        adUnitId: adUnitId, // Assurez-vous que adUnitId est défini
        size: size,
        request: AdRequest(),
        listener: BannerAdListener(
          onAdLoaded: (_) {
            setState(() {
              _isAdLoaded = true;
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

  void _loadRewardedAd() {
    RewardedAd.load(
      adUnitId: "ca-app-pub-3940256099942544/5224354917", // Remplace par ton ID
      request: AdRequest(),
      rewardedAdLoadCallback: RewardedAdLoadCallback(
        onAdLoaded: (RewardedAd ad) {
          setState(() {
            _rewardedAd = ad;
          });
        },
        onAdFailedToLoad: (LoadAdError error) {
          print('Échec de chargement de la vidéo : $error');
        },
      ),
    );
  }
  void _showRewardedAd() {
    if (_rewardedAd != null) {
      _rewardedAd!.show(
        onUserEarnedReward: (AdWithoutView ad, RewardItem reward) {
          _showThanksDialog();
        },
      );
    } else {
      print("La vidéo n'est pas encore prête");
    }
  }
  void _showThanksDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text("Merci pour votre soutien !"),
        content: Text("Votre visionnage nous aide à continuer."),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text("OK"),
          ),
        ],
      ),
    );
    _loadRewardedAd(); // Recharge une nouvelle annonce après affichage
  }

  @override
  void dispose() {
    _bannerAd.dispose();
    super.dispose();
  }

  // New reusable card widget
  Widget buildCard({
    required IconData icon,
    required String title,
    required Color color,
    required Color colorI,
    required VoidCallback onTap,
    required String semanticLabel,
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
                  Icon(icon, color: colorI, semanticLabel: semanticLabel),
                  SizedBox(height: 20),
                  Text(title,
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.black)),
                  SizedBox(height: 5),
                ],
              ),
              onTap: () {
                _incrementVisitCount(); // Incrémenter le compteur lors de l'interaction
                onTap();
              },
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    bool isDarkMode = themeProvider.themeMode == ThemeMode.dark;
    return Scaffold(
      backgroundColor: colorScheme.primary,
      appBar: AppBar(
  title: Text("Bienvenue sur KôKôRô"),
  automaticallyImplyLeading: false,
  actions: [
    Padding(
      padding: const EdgeInsets.only(right: 16.0),
      child: Row(
        children: [
          // Icône de la lune qui change de couleur selon le thème
          Icon(
            Icons.brightness_3, // Lune
            color: isDarkMode ? Colors.yellow : Colors.black, // Jaune en mode sombre, noir en mode clair
          ),
        //  SizedBox(width: 1.0), // Espacement entre l'icône et le Switch
          Switch(
            value: isDarkMode,
            onChanged: (bool value) {
              themeProvider.toggleTheme(); // Vous pouvez appeler la fonction qui change le thème ici
            },
          ),
        ],
      ),
    ),
  ],
),

      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text("Session active:",
                    style: TextStyle(
                        color: AppColors.Secon,
                        fontSize: 18,
                        decoration: TextDecoration.underline)),
                Text(" $nom $prenom",
                    style: TextStyle(
                      color: AppColors.Secon,
                      fontSize: 18,
                    )),
              ],
            ),
            ElevatedButton(
          onPressed: _rewardedAd != null ? _showRewardedAd : null,
          child: Text("Soutenez-nous en regardant une vidéo"),
        ),
            // ElevatedButton(
            //   onPressed: () {
            //     NotificationService.showReminderNotification();
            //   },
            //   child: Text('Tester Notification de Rappel (2 jours)'),
            // ),
            // SizedBox(height: 20),
            // ElevatedButton(
            //   onPressed: () {
            //     NotificationService.showPasswordChangeNotification();
            //   },
            //   child:
            //       Text('Tester Notification de Changement de MDP (30 jours)'),
            // ),
            // Center(
            //   child: SwitchListTile(
            //     title: Text('Mode Sombre'),
            //     value: isDarkMode,
            //     onChanged: (bool value) => themeProvider.toggleTheme(),
            //   ),
            // ),

            SizedBox(height: 10),
            if (_isAdLoaded)
              SizedBox(
                height: _bannerAd.size.height.toDouble(),
                width: _bannerAd.size.width.toDouble(),
                child: AdWidget(ad: _bannerAd),
              ),
            SizedBox(height: 20),
            Container(
              height: 20,
              child: Marquee(
                text:
                    'Statistiques sur la cybersécurité: 80% des utilisateurs ont des mots de passe faibles. 40% ne changent jamais leur mot de passe.',
                style: TextStyle(fontSize: 16, color: Colors.white),
                scrollAxis: Axis.horizontal,
                crossAxisAlignment: CrossAxisAlignment.center,
                blankSpace: 20.0,
                velocity: 50.0,
                pauseAfterRound: Duration(seconds: 0),
                startPadding: 10.0,
                accelerationDuration: Duration(seconds: 1),
                accelerationCurve: Curves.linear,
                decelerationDuration: Duration(milliseconds: 500),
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
                  title: "Catégories de comptes",
                  color: Colors.teal[100]!,
                  onTap: () {
                    Navigator.of(context).push(
                        MaterialPageRoute(builder: (_) => HomeGenerator()));
                  },
                  colorI: Colors.green,
                  semanticLabel: 'Générateur de mots de passe sécurisé',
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
                  semanticLabel: 'Calculer la force du mot de passe',
                ),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                buildCard(
                  icon: Icons.quiz,
                  title: "Quiz Sécurité",
                  color: Colors.white,
                  onTap: () {
                    Navigator.of(context)
                        .push(MaterialPageRoute(builder: (_) => QuizPage()));
                  },
                  colorI: Colors.orange,
                  semanticLabel: 'Quiz sur la sécurité',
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
                  semanticLabel: 'Faits intéressants sur la sécurité',
                ),
              ],
            ),
            SizedBox(height: 20),
          ],
        ),
      ),
        floatingActionButton: FloatingActionButton.extended(
        onPressed: _rewardedAd != null ? _showRewardedAd : null,
        icon: Icon(Icons.play_circle_fill),
        label: Text("Soutenez-nous"),
        backgroundColor: Colors.blue,
      ),
    );
  }
}
