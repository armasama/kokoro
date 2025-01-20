import 'package:flutter/material.dart';
import 'package:generateur_mdp/Home/HomePage.dart';
import 'package:generateur_mdp/auth/inscription.dart';
import 'package:generateur_mdp/auth/login.dart';
import 'package:generateur_mdp/intro.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:spring/spring.dart';

class SplashScreen extends StatefulWidget {
  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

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
    bool isFirstTime = prefs.getBool('isFirstTime') ?? true;
    bool isRegistered = prefs.getBool('isRegistered') ?? false;

    await Future.delayed(Duration(seconds: 5)); // Temps d'attente du splash

    if (isFirstTime) {
      // Si c'est la première fois, montre l'intro puis l'inscription
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => IntroView ()),
      );
    }
    else if (!isRegistered) {
      // Si l'utilisateur s'est mal connecte  on redirige vers le Login
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => RegisterScreen()),
      );
    } else {
      // Si l'utilisateur a déjà un compte, on redirige vers le Login
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => LoginScreen()),
      );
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
