import 'package:flutter/material.dart';
import 'package:generateur_mdp/Home/HomePage.dart';
import 'package:generateur_mdp/auth/login.dart';
import 'package:generateur_mdp/intro.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:local_auth/local_auth.dart';
import 'package:spring/spring.dart';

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
        color: Colors.white,
        
        // decoration: BoxDecoration(
        //   gradient: LinearGradient(
        //     colors: [colorScheme.primary, colorScheme.secondary],
        //     begin: Alignment.topLeft,
        //     end: Alignment.bottomRight,
        //   ),
        // ),
        child:  Center(
          child: Spring.scale(
            start: 0.2,
            end: 0.8,
            animDuration: const Duration(seconds: 10),
            delay: const Duration(milliseconds: 2),
            child: Image.asset(
              "assets/k.png",  height: 300,
            ),
            // animStatus: (AnimStatus status) {
            //   if (status == AnimStatus.completed) {
            //     /* Navigator.push(
            //         context,
            //         MaterialPageRoute(
            //             builder: (context) => const OnBoardingPage())); */
            //       Navigator.pushNamedAndRemoveUntil(
            //         context, dividerR, (route) => false);      
            //   }
            // },
          ),
        )
        ,
      ),
    );
  }
}
