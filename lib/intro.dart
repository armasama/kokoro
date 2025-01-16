// ignore_for_file: prefer_const_constructors

import 'package:generateur_mdp/auth/inscription.dart';
import 'package:generateur_mdp/Home/HomePage.dart';
import 'package:generateur_mdp/config/appColors.dart';
import 'package:introduction_screen/introduction_screen.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

final colorScheme = ColorScheme.fromSeed(seedColor: Color(0xFF007BFF));

class IntroView extends StatefulWidget {
  const IntroView({Key? key}) : super(key: key);

  @override
  State<IntroView> createState() => _IntroViewState();
}

class _IntroViewState extends State<IntroView> {
  List<PageViewModel> getPages() {
    return [
      PageViewModel(
        title: "Votre sécurité, notre priorité",
        body:
            "Générez des mots de passe sécurisés et uniques en quelques secondes.",
        image: Padding(
          padding: const EdgeInsets.only(top: 30),
          child: Image.asset("assets/rb.png"),
        ),
        decoration: PageDecoration(
          pageColor: colorScheme.primary,
          bodyTextStyle: TextStyle(
            color: AppColors.Secon,
            fontSize: 19.0,
          ),
          titleTextStyle: TextStyle(
            color: AppColors.Secon,
            fontSize: 28.0,
            fontWeight: FontWeight.w800,
          ),
        ),
      ),
      PageViewModel(
        title: "Des mots de passe à votre mesure",
        body:
            "Choisissez les critères : minuscules, majuscules, chiffres et caractères spéciaux.",
        image: Padding(
          padding: const EdgeInsets.only(top: 30),
          child: Image.asset(
            "assets/rb2.png",
          ),
        ),
        decoration: PageDecoration(
          pageColor: colorScheme.primary,
          bodyTextStyle: TextStyle(
            color: AppColors.Secon,
            fontSize: 19.0,
          ),
          titleTextStyle: TextStyle(
            color: AppColors.Secon,
            fontSize: 28.0,
            fontWeight: FontWeight.w800,
          ),
        ),
      ),
      PageViewModel(
        title: "Enregistrez et accédez à vos mots de passe",
        bodyWidget: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              textAlign: TextAlign.justify,
              "Commencez >",
              style: TextStyle(fontSize: 19.0, color: AppColors.Secon),
            ),
          ],
        ),
        image: Padding(
          padding: const EdgeInsets.only(top: 30),
          child: Image.asset("assets/r.png"),
        ),
        decoration: PageDecoration(
          pageColor: colorScheme.primary,
          bodyTextStyle: TextStyle(
            color: Colors.black,
            fontSize: 19.0,
          ),
          titleTextStyle: TextStyle(
            color: AppColors.Secon,
            fontSize: 28.0,
            fontWeight: FontWeight.w800,
          ),
        ),
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return IntroductionScreen(
      pages: getPages(),
      onDone: () async {
        // Marque que l'utilisateur a vu l'intro
        SharedPreferences preferences = await SharedPreferences.getInstance();
        preferences.setBool("hasSeenIntro", true);

        // Vérification si l'utilisateur est connecté
        bool isLoggedIn = preferences.getBool('isLoggedIn') ?? false;
        bool isBiometricEnabled = preferences.getBool('isBiometricEnabled') ?? false; // Vérification de la biométrie

        // Naviguer en fonction de l'état de connexion et de biométrie
        if (!isLoggedIn) {
          Navigator.of(context).pushReplacement(
            MaterialPageRoute(builder: (_) => RegisterScreen()),
          );
        } else {
          if (isBiometricEnabled) {
            // Si la biométrie est activée, redirige vers la page d'accueil après authentification biométrique
            // (Cela se gère plus dans SplashScreen ou LoginScreen)
            Navigator.of(context).pushReplacement(
              MaterialPageRoute(builder: (_) => HomePage()),
            );
          } else {
            // Sinon, rediriger vers la HomePage sans passer par la biométrie
            Navigator.of(context).pushReplacement(
              MaterialPageRoute(builder: (_) => HomePage()),
            );
          }
        }
      },
      showSkipButton: true,
      skip: Text(
        'Passer',
        style: TextStyle(
          color: colorScheme.primary,
        ),
      ),
      next: Icon(
        Icons.arrow_forward,
        color: colorScheme.primary,
      ),
      done: Icon(
        Icons.arrow_forward,
        color: colorScheme.primary,
      ),
      dotsDecorator: DotsDecorator(
        size: Size(10.0, 10.0),
        color: colorScheme.primary,
        activeSize: Size(22.0, 10.0),
        activeColor: colorScheme.primary,
        activeShape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(25.0)),
        ),
      ),
    );
  }
}
