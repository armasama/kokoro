import 'dart:async';
import 'package:convex_bottom_bar/convex_bottom_bar.dart';
import 'package:flutter/material.dart';
import 'package:generateur_mdp/auth/login.dart';  // Assurez-vous d'avoir la bonne importation de la page de login
import 'package:generateur_mdp/Home/PassGenerator.dart';
import 'package:generateur_mdp/Home/about.dart';
import 'package:generateur_mdp/Home/homeBase.dart';
import 'package:generateur_mdp/Home/liste_mdp.dart';
import 'package:generateur_mdp/config/appColors.dart';
import 'package:showcaseview/showcaseview.dart';
import 'package:shared_preferences/shared_preferences.dart';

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

class _HomePageState extends State<HomePage> {
  final GlobalKey _homeTabKey = GlobalKey();
  final GlobalKey _rapideTabKey = GlobalKey();
  final GlobalKey _listeTabKey = GlobalKey();
  final GlobalKey _aboutTabKey = GlobalKey();
  
  // Variables pour gérer le timer d'inactivité
  Timer? _inactivityTimer;
  final int _inactivityDuration = 6 * 60; // 5 minutes d'inactivité
  DateTime _lastActivityTime = DateTime.now();

  @override
  void initState() {
    super.initState();
    _checkFirstTime();
    _startInactivityTimer();  // Démarre le timer à l'initialisation
  }

  // Vérifier si c'est la première fois que l'utilisateur utilise l'application
  Future<void> _checkFirstTime() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    bool isFirstTime = prefs.getBool('showShowcase') ?? true;

    if (isFirstTime) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        ShowCaseWidget.of(context)?.startShowCase([
          _homeTabKey,
          _rapideTabKey,
          _listeTabKey,
          _aboutTabKey,
        ]);
      });
      await prefs.setBool('showShowcase', false);
    }
  }

  // Démarrer le timer d'inactivité
  void _startInactivityTimer() {
    _inactivityTimer?.cancel();  // Annule un ancien timer
    _inactivityTimer = Timer(Duration(seconds: _inactivityDuration), _redirectToLogin);
  }

  // Rediriger vers la page de connexion après inactivité
  void _redirectToLogin() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setBool('isLoggedIn', false); // Marquer l'utilisateur comme déconnecté

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => LoginScreen()),  // Redirige vers la page de login
    );
  }

  // Réinitialiser le timer à chaque interaction de l'utilisateur
  void _resetInactivityTimer() {
    _lastActivityTime = DateTime.now();
    _startInactivityTimer();  // Redémarre le timer à chaque interaction
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _resetInactivityTimer,  // Réinitialiser à chaque clic
      onPanUpdate: (_) => _resetInactivityTimer(),  // Réinitialiser à chaque mouvement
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
                description: 'C\'est l\'écran principal, tu peux naviguer vers ici.',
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
                description: 'Génèrez des mots de passe sécurisés pour usage rapide ici.',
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
                description: 'Accède à la liste de mots de passe rapide sauvegardés.',
                child: Icon(
                  Icons.list,
                  color: AppColors.White,
                ),
              ),
            ),
            TabItem(
              title: 'A propos',
              icon: Showcase(
                key: _aboutTabKey,
                title: 'A propos',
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

  @override
  void dispose() {
    _inactivityTimer?.cancel();  // Annule le timer lors de la fermeture de la page
    super.dispose();
  }
}
