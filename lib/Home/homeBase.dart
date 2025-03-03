// ignore_for_file: prefer_const_constructors, unused_element, sized_box_for_whitespace

import 'dart:async';
import 'package:flutter/material.dart';
import 'package:generateur_mdp/Home/quotesCarousel.dart';
import 'package:generateur_mdp/Home/tips.dart';
import 'package:generateur_mdp/calculator.dart';
import 'package:generateur_mdp/categoryPass.dart';
import 'package:generateur_mdp/config/appColors.dart';
import 'package:generateur_mdp/services/notif.dart';
import 'package:generateur_mdp/quizPage.dart';
import 'package:generateur_mdp/savoir.dart';
import 'package:generateur_mdp/config/theme_provider.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:marquee/marquee.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:workmanager/workmanager.dart';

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
    // _loadRewardedAd();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _loadRewardedAd(); // 🟢 Charge une annonce dès que l’application est prête.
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

// bool _isLoadingAd = false; // Empêche les requêtes multiples
// // Pub interstitiel
// void _loadInterstitialAd() {
//   if (_isLoadingAd) return; // Empêche de charger plusieurs fois

//   _isLoadingAd = true; // On indique qu'une annonce est en cours de chargement

//   InterstitialAd.load(
//    //  adUnitId: 'ca-app-pub-3940256099942544/1033173712', // pour le test
//     adUnitId: 'ca-app-pub-2953223334752152/1287081458', // réel
//     request: AdRequest(),
//     adLoadCallback: InterstitialAdLoadCallback(
//       onAdLoaded: (InterstitialAd ad) {

//         _interstitialAd = ad;
//         _isInterstitialAdReady = true;
//         _isLoadingAd = false; // L'annonce est prête, donc plus besoin de charger

//         // Gestion des événements
//         ad.fullScreenContentCallback = FullScreenContentCallback(
//           onAdDismissedFullScreenContent: (InterstitialAd ad) {
//             ad.dispose(); // Libérer la mémoire
//             _isInterstitialAdReady = false;
//             _loadInterstitialAd(); // Charger une nouvelle annonce
//           },
//           onAdFailedToShowFullScreenContent: (InterstitialAd ad, AdError error) {
//             ad.dispose();
//             _isInterstitialAdReady = false;
//           },
//         );
//       },
//       onAdFailedToLoad: (LoadAdError error) {
//         print('Échec du chargement: ${error.message}');
//         _isInterstitialAdReady = false;
//         _isLoadingAd = false; // Réinitialisation

//         // Réessaye après un délai croissant pour éviter le spam
//         Future.delayed(Duration(seconds: 15), () {
//           _loadInterstitialAd();
//         });
//       },
//     ),
//   );
// }

// // Fonction pour afficher l'interstitiel
// void _showInterstitialAd() {
//   if (_isInterstitialAdReady) {
//     _interstitialAd?.show();
//   } else {
//     print('L\'annonce interstitielle n\'est pas prête');
//   }
// }

  bool _isLoadingAd = false; // Empêche les requêtes multiples
  int _retryAttempt = 0; // Compteur pour le délai progressif en cas d’échec

  void _loadInterstitialAd() {
    if (_isLoadingAd || _isInterstitialAdReady)
      return; // Vérification pour éviter les doublons

    _isLoadingAd = true;

    InterstitialAd.load(
      adUnitId: 'ca-app-pub-3940256099942544/1033173712', // pour le test
      // adUnitId: 'ca-app-pub-2953223334752152/1287081458', // ID réel
      request: AdRequest(),
      adLoadCallback: InterstitialAdLoadCallback(
        onAdLoaded: (InterstitialAd ad) {
          _interstitialAd = ad;
          _isInterstitialAdReady = true;
          _isLoadingAd = false;
          _retryAttempt = 0; // Réinitialisation du compteur de tentatives

          // Gestion des événements de l'interstitiel
          ad.fullScreenContentCallback = FullScreenContentCallback(
            onAdDismissedFullScreenContent: (InterstitialAd ad) {
              ad.dispose();
              _isInterstitialAdReady = false;
              // 🟢 Ajout d'un délai avant de recharger pour éviter le spam
              Future.delayed(Duration(seconds: 10), _loadInterstitialAd);
            },
            onAdFailedToShowFullScreenContent:
                (InterstitialAd ad, AdError error) {
              ad.dispose();
              _isInterstitialAdReady = false;
            },
          );
        },
        onAdFailedToLoad: (LoadAdError error) {
          print('Échec du chargement: ${error.message}');
          _isInterstitialAdReady = false;
          _isLoadingAd = false;

          // Réessaye après un délai croissant (5s, 10s, 60s, max 1 min)
          _retryAttempt++;
          int delay =
              (5 * _retryAttempt).clamp(5, 60); // Entre 5 et 60 secondes
          Future.delayed(Duration(seconds: delay), _loadInterstitialAd);
        },
      ),
    );
  }

// Fonction pour afficher l'interstitiel
  void _showInterstitialAd() {
    if (_isInterstitialAdReady) {
      _interstitialAd?.show();
    } else {
      print('L\'annonce interstitielle n\'est pas prête');
    }
  }

//pub barniere
  // final adUnitId = 'ca-app-pub-2953223334752152/2278230890';//reel
  final adUnitId = 'ca-app-pub-3940256099942544/2435281174'; //test
  // final adUnitId = Platform.isAndroid
  //     ? 'ca-app-pub-2953223334752152/2278230890'
  //     : 'ca-app-pub-3940256099942544/2435281174';

  void _loadBannerAd() async {
    print("barniere chargee");
//     final size = await AdSize.getCurrentOrientationAnchoredAdaptiveBannerAdSize(
//         MediaQuery.sizeOf(context).width.truncate());
// print("barniere chargee2");
//     // Assurez-vous que 'size' n'est pas null
//     if (size != null) {
//       _bannerAd = BannerAd(
//         adUnitId: adUnitId, // Assurez-vous que adUnitId est défini
//         size: size,
//         request: AdRequest(),
//         listener: BannerAdListener(
//           onAdLoaded: (_) {
//             setState(() {
//               _isAdLoaded = true;
//               print("barniere chargee3");
//               print("${_isAdLoaded}  le barner");
//             });
//           },
//           onAdFailedToLoad: (ad, error) {
//             ad.dispose();
//             print('Erreur de chargement de la bannière : $error');
//              // Recharger après 30 secondes en cas d'échec
//           Future.delayed(Duration(seconds: 30), _loadBannerAd);
//           },
//         ),
//       );

//       _bannerAd.load();
//     } else {
//       print('Erreur : la taille de l\'annonce est nulle.');
//     }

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

  // void _loadRewardedAd() {
  //   RewardedAd.load(
  //      adUnitId:"ca-app-pub-2953223334752152/5831392701", //id reel
  //    // adUnitId: "ca-app-pub-3940256099942544/5224354917", // Remplace par ton ID
  //     request: AdRequest(),
  //     rewardedAdLoadCallback: RewardedAdLoadCallback(
  //       onAdLoaded: (RewardedAd ad) {
  //         setState(() {
  //           _rewardedAd = ad;
  //         });
  //       },
  //       onAdFailedToLoad: (LoadAdError error) {
  //         print('Échec de chargement de la vidéo : $error');

  //       },
  //     ),
  //   );
  // }

  // void _showRewardedAd() {
  //   if (_rewardedAd != null) {
  //     _rewardedAd!.show(
  //       onUserEarnedReward: (AdWithoutView ad, RewardItem reward) {
  //         _showThanksDialog();
  //         _loadRewardedAd(); // Recharge une nouvelle annonce après affichage
  //       },
  //     );
  //   } else {
  //     print("La vidéo n'est pas encore prête");
  //   }
  // }

  bool _isRewardedAdReady = false;

  void _loadRewardedAd() {
    RewardedAd.load(
      adUnitId: "ca-app-pub-3940256099942544/5224354917", // id test
      //  adUnitId: "ca-app-pub-2953223334752152/5831392701", // ID réel
      request: AdRequest(),
      rewardedAdLoadCallback: RewardedAdLoadCallback(
        onAdLoaded: (RewardedAd ad) {
          setState(() {
            _rewardedAd = ad;
            _isRewardedAdReady = true; // ✅ Indique que l'annonce est prête
          });
          print("✅ Annonce récompensée chargée avec succès !");
        },
        onAdFailedToLoad: (LoadAdError error) {
          print('❌ Échec de chargement de la vidéo : ${error.message}');
          _isRewardedAdReady = false;

          // 🟢 Réessaie après un délai croissant (10s, max 1 min)
          int retryDelay = (10 * _retryAttempt).clamp(10, 60);
          _retryAttempt++;
          Future.delayed(Duration(seconds: retryDelay), _loadRewardedAd);
        },
      ),
    );
  }

  void _showRewardedAd() {
    if (_isRewardedAdReady && _rewardedAd != null) {
      _rewardedAd!.show(
        onUserEarnedReward: (AdWithoutView ad, RewardItem reward) {
          print("🎉 Récompense obtenue: ${reward.amount} ${reward.type}");
          _showThanksDialog();
        },
      );

      // 🟢 Recharge une nouvelle annonce après l'affichage
      _rewardedAd = null;
      _isRewardedAdReady = false;
      _loadRewardedAd();
    } else {
      print("⚠️ L'annonce récompensée n'est pas encore prête.");
      _loadRewardedAd(); // 🟢 Recharge immédiatement si elle n'était pas disponible
    }
  }

  void _showThanksDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(
          "Merci pour votre soutien!",
          textAlign: TextAlign.center,
        ),
        content: Text(
          "Votre visionnage nous aide à continuer.",
          textAlign: TextAlign.center,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text("OK"),
          ),
        ],
      ),
    );
    // _loadRewardedAd(); // Recharge une nouvelle annonce après affichage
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
      backgroundColor: isDarkMode ? Colors.black : colorScheme.primary,
      appBar: AppBar(
        title: Text("KôKôRô"),
        automaticallyImplyLeading: false,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16.0),
            child: Row(
              children: [
                // Icône de la lune qui change de couleur selon le thème
                Icon(
                  Icons.brightness_3, // Lune
                  color: isDarkMode
                      ? Colors.yellow
                      : Colors
                          .black, // Jaune en mode sombre, noir en mode clair
                ),
                Switch(
                  value: isDarkMode,
                  onChanged: (bool value) {
                    themeProvider
                        .toggleTheme(); // Vous pouvez appeler la fonction qui change le thème ici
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
            SizedBox(height: 10),
            if (_isAdLoaded)
              SizedBox(
                height: _bannerAd.size.height.toDouble(),
                width: _bannerAd.size.width.toDouble(),
                child: AdWidget(ad: _bannerAd),
              ),
            SizedBox(height: 20),
//             TextButton(
//                 onPressed: () {
//                   //  NotificationService.showReminderNotification();
//                   print("fait");
//                   Workmanager().registerPeriodicTask(
//                     "daily_reminder",
//                     "showDailyReminder",
//                     frequency: Duration(minutes: 15),
//                   );
//                   print("fini");
// //   Workmanager().registerOneOffTask(
// //     "oneoff-task-identifier",
// //     "simpleTask",
// //     initialDelay: Duration(seconds: 10)
// // );
//                 },
//                 child: Text(
//                   "tttt",
//                   style: TextStyle(color: Colors.black),
//                 )),

            Container(
              height: 20,
              child: Marquee(
                text:
                    'Statistiques sur la cybersécurité: 80% des utilisateurs ont des mots de passe faibles. 40% ne changent jamais leur mot de passe.',
                style: TextStyle(
                    fontSize: 16,
                    color: isDarkMode ? Colors.white : Colors.black),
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
                  color: isDarkMode ? Colors.white : Colors.teal[100]!,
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
                  color: isDarkMode ? Colors.white : Colors.white,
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
                  color: isDarkMode ? Colors.white : Colors.white,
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
                  color: isDarkMode ? Colors.white : Colors.white,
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
      floatingActionButton: SizedBox(
        width: 180, // Ajuste la taille du bouton
        height: 38,
        child: FloatingActionButton.extended(
          onPressed: _rewardedAd != null
              ? _showRewardedAd
              : null, // Désactivé si la vidéo n'est pas prête
          icon: Icon(Icons.play_circle_fill, size: 24),
          label: Text(
            "Soutenez-nous ",
            style: TextStyle(fontSize: 14),
          ),
          backgroundColor: _rewardedAd != null
              ? AppColors.Ter
              : Colors.grey, // Bleu si prêt, gris sinon
          disabledElevation: 0, // Enlève l'ombre quand désactivé
        ),
      ),
    );
  }
}
