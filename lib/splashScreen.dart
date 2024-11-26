import 'package:flutter/material.dart';
import 'package:generateur_mdp/Home/HomePage.dart';
import 'package:generateur_mdp/auth/login.dart';
import 'package:generateur_mdp/intro.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:local_auth/local_auth.dart';

class SplashScreen extends StatefulWidget {
  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  final LocalAuthentication auth = LocalAuthentication(); // Authentification biométrique

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      duration: const Duration(seconds: 5),
      vsync: this,
    )..forward();

    _animation = Tween<double>(begin: 0, end: 1).animate(_controller);

    // Vérification après un délai de 7 secondes
    _checkUserStatus();
  }

  Future<void> _checkUserStatus() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    bool hasSeenIntro = prefs.getBool('hasSeenIntro') ?? false;
    bool isLoggedIn = prefs.getBool('isLoggedIn') ?? false;
    bool isBiometricEnabled = prefs.getBool('isBiometricEnabled') ?? false; // Vérifier si la biométrie est activée

    // Naviguer vers la page appropriée après 7 secondes
    await Future.delayed(Duration(seconds: 7));

    if (!hasSeenIntro) {
      // Si l'utilisateur n'a pas vu l'intro, rediriger vers l'écran d'introduction
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (context) => IntroView()),
      );
    } else if (!isLoggedIn) {
      // Si l'utilisateur n'est pas connecté, rediriger vers la page de connexion
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (context) => LoginScreen()),
      );
    } else {
      // Si l'utilisateur est connecté et la biométrie est activée
      if (isBiometricEnabled) {
        // Demander l'authentification biométrique avant de naviguer vers la HomePage
        bool authenticated = await auth.authenticate(
          localizedReason: 'Veuillez vous authentifier pour accéder à vos mots de passe',
          options: const AuthenticationOptions(biometricOnly: true),
        );

        if (authenticated) {
          // Si l'utilisateur est authentifié biométriquement, aller à la HomePage
          Navigator.of(context).pushReplacement(
            MaterialPageRoute(builder: (context) => HomePage()),
          );
        } else {
          // Si l'authentification biométrique échoue, aller à la page de login
          Navigator.of(context).pushReplacement(
            MaterialPageRoute(builder: (context) => LoginScreen()),
          );
        }
      } else {
        // Si la biométrie n'est pas activée, rediriger vers la HomePage directement
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(builder: (context) => HomePage()),
        );
      }
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  final colorScheme = ColorScheme.fromSeed(seedColor: Color(0xFF007BFF));

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [colorScheme.primary, colorScheme.secondary],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Center(
          child: FadeTransition(
            opacity: _animation,
            child: Transform.rotate(
              angle: _controller.value * 2 * 3.14159, // Rotation complète
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.vpn_key, size: 100, color: Colors.white), // Ton logo ou une icône
                  SizedBox(height: 20),
                  Text(
                    'Générateur de Mot de Passe',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
