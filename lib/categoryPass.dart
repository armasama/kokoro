import 'package:flutter/material.dart';

import 'package:generateur_mdp/categoryPassW/banqueFin/addBanq.dart';
import 'package:generateur_mdp/categoryPassW/ecom/addEcom.dart';

import 'package:generateur_mdp/categoryPassW/emails/addEmail.dart';
import 'package:generateur_mdp/categoryPassW/reseauxSociaux/addReseau.dart';
import 'package:generateur_mdp/categoryPassW/streami/addStream.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';




final colorScheme = ColorScheme.fromSeed(seedColor: Color(0xFF007BFF));

class HomeGenerator extends StatefulWidget {
  @override
  State<HomeGenerator> createState() => _HomeGeneratorState();
}

late BannerAd _bannerAd;

  bool _isBannerAdReady = false;

  InterstitialAd? _interstitialAd;

  bool _isInterstitialAdReady = false;

class _HomeGeneratorState extends State<HomeGenerator> {
@override
  void initState() {
    // TODO: implement initState
    super.initState();
    _loadInterstitialAd();
  }

   void _loadInterstitialAd() {
    InterstitialAd.load(
      adUnitId: 'ca-app-pub-3940256099942544/1033173712', // pour le test
      //  adUnitId: 'ca-app-pub-2953223334752152/1287081458', // pour le reel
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


  final List<Category> categories = [
    Category(
      title: 'Emails',
      icon: Icons.email,
      color: Colors.blue,
      navigateTo: AddEmailPage(),
    ),
    Category(
      title: 'Réseaux sociaux',
      icon: Icons.people,
      color: Colors.purple,
      navigateTo: AddReseauPage(),
    ),
    Category(
      title: 'Banque et finance',
      icon: Icons.account_balance,
      color: Colors.green,
      navigateTo: AddBanPage(),
    ),
    Category(
      title: 'E-commerce',
      icon: Icons.shopping_cart,
      color: Colors.orange,
      navigateTo: AddEcomPage(),
    ),
    Category(
      title: 'Services de streaming',
      icon: Icons.tv,
      color: Colors.red,
      navigateTo: AddSPage(),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      
      backgroundColor: colorScheme.primary,

      appBar: AppBar(
        title: Text('Catégories de mots de passe'),
        leading:IconButton(onPressed: () {
          Navigator.pop(context);
        }, icon: Icon(Icons.arrow_back)) ,
      ),
      body: Padding(
        padding: const EdgeInsets.all(10.0),
        child: GridView.builder(
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2, // Deux cartes par ligne
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
            childAspectRatio: 3 / 2, // Aspect ratio des cartes
          ),
          itemCount: categories.length,
          itemBuilder: (context, index) {
            final category = categories[index];
            return GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => category.navigateTo!),
                );
              },
              child: Card(
                color: category.color,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(category.icon, size: 40, color: Colors.white),
                    SizedBox(height: 10),
                    Text(
                      textAlign: TextAlign.center,
                      category.title!,
                      style: TextStyle(

                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class Category {
  final String? title;
  final IconData? icon;
  final Color? color;
  final Widget? navigateTo;

  Category({
     this.title,
    this.icon,
     this.color,
    this.navigateTo,
  });
}

