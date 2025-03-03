// ignore_for_file: prefer_const_constructors

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:generateur_mdp/auth/login.dart';
import 'package:generateur_mdp/categoryPass.dart';
import 'package:generateur_mdp/main.dart';
import 'package:generateur_mdp/model/inactive.dart';
import 'package:generateur_mdp/config/theme_provider.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AboutApp extends StatefulWidget {
  @override
  State<AboutApp> createState() => _AboutAppState();
}

class _AboutAppState extends State<AboutApp> with RouteAware {
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    routeObserver.subscribe(this, ModalRoute.of(context)!);
    InactivityHandler().startTimer(context);
  }

  @override
  void dispose() {
    routeObserver.unsubscribe(this);
    InactivityHandler().stopTimer();
    super.dispose();
  }

  // Variables pour gérer le timer d'inactivité
  Timer? _inactivityTimer;
  // 5 minutes d'inactivité
  DateTime _lastActivityTime = DateTime.now();
  // Réinitialiser le timer à chaque interaction de l'utilisateur
  void _resetInactivityTimer() {
    _lastActivityTime = DateTime.now();
    _inactivityTimer?.cancel(); // Annule le timer existant
    _startInactivityTimer(); // Redémarre le timer à chaque interaction
  }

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

  void _redirectToLogin() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setBool('isLoggedIn', false);
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => LoginScreen()),
    );
  }

  @override
  void initState() {
    super.initState();
    InactivityHandler().stopTimer();
    print("timer stop");
  }

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    bool isDarkMode = themeProvider.themeMode == ThemeMode.dark;
    return GestureDetector(
      onTap: () {
        // Réinitialisez le timer d'inactivité à chaque interaction
        setState(() {
          _resetInactivityTimer();
          print("timer annuler quiz");
        });
        InactivityHandler().userInteraction(context);
      },
      onPanUpdate: (details) {
        InactivityHandler().userInteraction(context);
        setState(() {
          _resetInactivityTimer();
          print("timer annuler quiz scrol");
        });
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text('À propos'),
          centerTitle: true,
       //   backgroundColor: colorScheme.primary,
        ),
        body: Container(
          color:isDarkMode?Colors.black: Colors.lightBlue[50],
          child: SingleChildScrollView(
            padding: EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Image.asset(
                    'assets/k.png',
                    height: 120,
                    color: isDarkMode?Colors.white : null,
                  ),
                ),
                SizedBox(height: 20),
                Center(
                  child: Text(
                    'À propos de KôKôRô',
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                      color: colorScheme.primary,
                      decoration: TextDecoration.underline,
                    ),
                  ),
                ),
                SizedBox(height: 10),
                Text(
                  'KôKôRô est une application innovante conçue pour vous aider à générer des mots de passe sécurisés et à comprendre l\'importance de la sécurité en ligne.',
                  style: TextStyle(fontSize: 18, color:isDarkMode?Colors.white: Colors.black87),
                ),
                SizedBox(height: 20),
                Center(
                  child: Text(
                    'Fonctionnalités clés :',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: colorScheme.primary,
                      decoration: TextDecoration.underline,
                    ),
                  ),
                ),
                SizedBox(height: 10),
                ..._buildFeatureList(),
                SizedBox(height: 20),
                Center(
                  child: Text(
                    'Pourquoi la sécurité des mots de passe est-elle importante ?',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: colorScheme.primary,
                      decoration: TextDecoration.underline,
                    ),
                  ),
                ),
                SizedBox(height: 10),
                Text(
                  'Les mots de passe sont souvent la première ligne de défense contre le vol de données et d\'identité. Notre application vous aide à créer des mots de passe forts et uniques pour protéger vos informations personnelles.',
                  style: TextStyle(fontSize: 18, color:isDarkMode?Colors.white: Colors.black87),
                ),
                SizedBox(height: 20),
                Center(
                  child: Text(
                    'Contactez-nous',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: colorScheme.primary,
                      decoration: TextDecoration.underline,
                    ),
                  ),
                ),
                SizedBox(height: 10),
                Text(
                  'Pour toute question ou suggestion, n\'hésitez pas à nous contacter à :',
                  style: TextStyle(fontSize: 18, color:isDarkMode?Colors.white: Colors.black87),
                ),
                SizedBox(height: 5),
                Text(
                  'armasama7@gmail.com',
                  style: TextStyle(
                    fontSize: 18,
                    color: colorScheme.primary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
SizedBox(height: 15),
                 Center(
                   child: Text(
                    'VERSION : 1.1.0',
                    style: TextStyle(
                      fontSize: 18,
                      color: colorScheme.primary,
                      fontWeight: FontWeight.bold,
                    ),
                                   ),
                 ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  List<Widget> _buildFeatureList() {
        final themeProvider = Provider.of<ThemeProvider>(context);
    bool isDarkMode = themeProvider.themeMode == ThemeMode.dark;
    List<String> features = [
      'Générateur de mots de passe sécurisés',
      'Conseils et astuces de sécurité',
      'Quiz interactif sur la cybersécurité',
      'Calculateur de force de mot de passe',
      'Gestionnaire de mots de passe intégré',
    ];

    return features
        .map((feature) => GestureDetector(
              onTap: () {
                // Réinitialisez le timer d'inactivité à chaque interaction
                setState(() {
                  _resetInactivityTimer();
                  print("timer annuler quiz");
                });
                InactivityHandler().userInteraction(context);
              },
              onPanUpdate: (details) {
                InactivityHandler().userInteraction(context);
                setState(() {
                  _resetInactivityTimer();
                  print("timer annuler quiz scrol");
                });
              },
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 5.0),
                child: Row(
                  children: [
                    Icon(Icons.check_circle, color: colorScheme.primary),
                    SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        feature,
                        style: TextStyle(fontSize: 18, color:isDarkMode?Colors.white: Colors.black87),
                      ),
                    ),
                  ],
                ),
              ),
            ))
        .toList();
  }
}
