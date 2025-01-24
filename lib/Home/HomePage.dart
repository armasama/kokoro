// ignore_for_file: prefer_const_constructors

import 'dart:async';
import 'dart:io';
import 'package:app_settings/app_settings.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:convex_bottom_bar/convex_bottom_bar.dart';
import 'package:flutter/material.dart';
import 'package:generateur_mdp/auth/login.dart';
import 'package:generateur_mdp/Home/PassGenerator.dart';
import 'package:generateur_mdp/Home/about.dart';
import 'package:generateur_mdp/Home/homeBase.dart';
import 'package:generateur_mdp/Home/liste_mdp.dart';
import 'package:generateur_mdp/config/appColors.dart';
import 'package:in_app_update/in_app_update.dart';
import 'package:showcaseview/showcaseview.dart';
import 'package:shared_preferences/shared_preferences.dart';


final GlobalKey<ShowCaseWidgetState> _showCaseKey =
    GlobalKey<ShowCaseWidgetState>();

void main() {
  runApp(ShowCaseWidget(
    builder: (context) => MyApp(),
  ));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Générateur de mot de passe',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: AppColors.Primary),
        useMaterial3: false,
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

int? _selectedTab = 0;
final List<Widget> _pages = [
  HomePage1(),
  PassGeneratorPage(),
  PasswordListPage(),
  AboutApp(),
];

final colorScheme = ColorScheme.fromSeed(seedColor: Color(0xFF007BFF));

class _HomePageState extends State<HomePage> with WidgetsBindingObserver {
  final GlobalKey _homeTabKey = GlobalKey();
  final GlobalKey _rapideTabKey = GlobalKey();
  final GlobalKey _listeTabKey = GlobalKey();
  final GlobalKey _aboutTabKey = GlobalKey();

  // Variables pour gérer le timer d'inactivité
  Timer? _inactivityTimer;
  // 5 minutes d'inactivité
  DateTime _lastActivityTime = DateTime.now();

  @override
  void initState() {
    super.initState();

 WidgetsBinding.instance.addObserver(this); // Ajout de l'observateur
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _checkInternetAndPrompt();
    });
    _checkInternetConnection();

    
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _checkInternetAndPrompt();
    });
    // _checkFirstTime();
    //_startInactivityTimer(); // Démarre le timer à l'initialisation
    // _checkForUpdates();
    _checkInternetConnection();
  }

  AppUpdateInfo? _updateInfo;
  bool _isConnected = true;

  // Vérifie la connexion Internet et affiche un dialogue si nécessaire
  Future<void> _checkInternetAndPrompt() async {
    print("Vérification de la connexion Internet...");
    _isConnected = await _checkInternetConnection();
    print("Connexion Internet : $_isConnected");
    if (!_isConnected) {
      print(" entre 3");
      _showInternetDialog();
      print(" entre 4");
    } else {
      print(" entre 5");
      _checkForUpdates();
      print(" entre 6");
    }
  }

  // // Vérifie si l'utilisateur est connecté à Internet
  // Future<bool> _checkInternetConnection() async {
  //   final connectivityResult = await Connectivity().checkConnectivity();
  //   return connectivityResult != ConnectivityResult.none;
  // }

  Future<bool> _checkInternetConnection() async {
    try {
      final result = await InternetAddress.lookup('google.com');
      if (result.isNotEmpty && result[0].rawAddress.isNotEmpty) {
        return true;
      }
    } catch (e) {
      return false;
    }
    return false;
  }

// Affiche un dialogue pour demander à l'utilisateur d'activer Internet
  void _showInternetDialog() {
    showDialog(
      context: context,
      builder: (con) => AlertDialog(
        title: const Text("Connexion Internet désactivée"),
        content: const Text(
          "Pour vérifier les mises à jour, il est recommandé d'activer votre connexion Internet. Voulez-vous l'activer ?",
        ),
        actions: [
          TextButton(
            child: const Text("Ignorer"),
            onPressed: () {
              Navigator.of(context).pop();
            },
          ),
          TextButton(
            child: const Text("Activer"),
            onPressed: () async{
              Navigator.of(context).pop();
             // AppSettings.openAppSettings();
              AppSettings.openAppSettings(type: AppSettingsType.wifi);
    //  _openWiFiSettings();
            },
          ),
        ],
      ),
    );
  }

 @override
  void dispose() {
    print("timer annuler");
      WidgetsBinding.instance.removeObserver(this); // Suppression de l'observateur
    _inactivityTimer
        ?.cancel(); // Annule le timer lors de la fermeture de la page
        print("timer annuler2");
    super.dispose();
  }

 @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      // Lorsque l'application revient au premier plan
      _checkInternetAndPrompt(); // Relance la vérification
    }
  }

  // Méthode pour vérifier les mises à jour
  Future<void> _checkForUpdates() async {
    print("Vérification des mises à jour...");
    try {
      final updateInfo = await InAppUpdate.checkForUpdate();
      setState(() {
        _updateInfo = updateInfo;
      });

      if (updateInfo.updateAvailability == UpdateAvailability.updateAvailable) {
        print("Mise à jour disponible !");
        InAppUpdate.startFlexibleUpdate().then((_) {
          InAppUpdate.completeFlexibleUpdate();
        });
      } else {
        print("Aucune mise à jour disponible.");
      }
    } catch (e, stackTrace) {
      print("Erreur lors de la vérification des mises à jour : $e");
      print("StackTrace : $stackTrace");
    }
  }

  Future<void> _checkFirstTime() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    bool isFirstTime = prefs.getBool('showShowcase') ?? true;

    if (isFirstTime) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        print("Vérification des clés Showcase...");
        print("homeTabKey monté : ${_homeTabKey.currentContext != null}");
        print("rapideTabKey monté : ${_rapideTabKey.currentContext != null}");
        print("listeTabKey monté : ${_listeTabKey.currentContext != null}");
        print("aboutTabKey monté : ${_aboutTabKey.currentContext != null}");

        ShowCaseWidget.of(context).startShowCase([
          if (_homeTabKey.currentContext != null) _homeTabKey,
          if (_rapideTabKey.currentContext != null) _rapideTabKey,
          if (_listeTabKey.currentContext != null) _listeTabKey,
          if (_aboutTabKey.currentContext != null) _aboutTabKey,
        ]);
      });
      await prefs.setBool('showShowcase', false);
    }
  }

  bool isConnected = true;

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

  // Rediriger vers Login après 3 minutes d'inactivité
  void _redirectToLogin() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setBool('isLoggedIn', false);
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => LoginScreen()),
    );
  }

  // Réinitialiser le timer à chaque interaction de l'utilisateur
  void _resetInactivityTimer() {
    _lastActivityTime = DateTime.now();
     _inactivityTimer?.cancel(); // Annule le timer existant
    _startInactivityTimer(); // Redémarre le timer à chaque interaction
  }


  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _resetInactivityTimer, // Réinitialiser à chaque clic
      onPanUpdate: (_) =>
          _resetInactivityTimer(), // Réinitialiser à chaque mouvement
      child: Scaffold(
        backgroundColor: Colors.white,
        bottomNavigationBar: ConvexAppBar(
          height: 50,
          backgroundColor: colorScheme.primary,
          activeColor: AppColors.Ter,
          color: colorScheme.onPrimary,
          items: [
            TabItem(
              title: 'Home',
              icon: Showcase(
                key: _homeTabKey,
                title: 'Accueil',
                description: 'Naviguez vers toutes les fonctionnalités ici',
                child: Icon(
                  Icons.home,
                  color: AppColors.White,
                ),
              ),
            ),
            TabItem(
              title: 'Rapide',
              icon: Showcase(
                key: _rapideTabKey,
                title: 'Générateur rapide',
                description:
                    'Génèrez des mots de passe sécurisés pour usage rapide ici.',
                child: Icon(
                  Icons.key,
                  color: AppColors.White,
                ),
              ),
            ),
            TabItem(
              title: 'Liste',
              icon: Showcase(
                key: _listeTabKey,
                title: 'Liste',
                description:
                    'Accède à la liste de mots de passe rapide sauvegardés.',
                child: Icon(
                  Icons.list,
                  color: AppColors.White,
                ),
              ),
            ),
            TabItem(
              title: 'À propos',
              icon: Showcase(
                key: _aboutTabKey,
                title: 'À propos',
                description: 'Obtiens plus d\'informations sur l\'application.',
                child: Icon(
                  Icons.info,
                  color: AppColors.White,
                ),
              ),
            ),
          ],
          initialActiveIndex: _selectedTab,
          onTap: (int index) {
            setState(() {
              _selectedTab = index;
              _resetInactivityTimer(); // Réinitialise le timer quand l'utilisateur change de tab
              print("timer annuler tab");
               
            });
          },
        ),
        body: Stack(
          children: [
            _pages[_selectedTab!],
          ],
        ),
      ),
    );
  }

 
}
