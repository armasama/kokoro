// ignore_for_file: prefer_const_constructors

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:generateur_mdp/auth/login.dart';
import 'package:generateur_mdp/main.dart';
import 'package:generateur_mdp/model/inactive.dart';
import 'package:generateur_mdp/config/theme_provider.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

class PasswordStrengthCalculator extends StatefulWidget {
  @override
  _PasswordStrengthCalculatorState createState() =>
      _PasswordStrengthCalculatorState();
}

class _PasswordStrengthCalculatorState extends State<PasswordStrengthCalculator>
    with RouteAware {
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

  // ignore: unused_field
  String _password = '';
  String _strengthMessage = '';

  void _calculateStrength(String password) {
    setState(() {
      _password = password;
      _strengthMessage = _evaluatePasswordStrength(password);
    });
  }

  String _evaluatePasswordStrength(String password) {
    if (password.isEmpty) {
      return 'Veuillez entrer un mot de passe';
    }

    // Critères de complexité
    final hasUpperCase = password.contains(RegExp(r'[A-Z]'));
    final hasLowerCase = password.contains(RegExp(r'[a-z]'));
    final hasDigits = password.contains(RegExp(r'\d'));
    final hasSpecialCharacters =
        password.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]'));

    int strengthScore = 0;

    // Calcul du score en fonction des critères de complexité
    if (password.length >= 6) strengthScore++;
    if (password.length >= 10) strengthScore++;
    if (hasUpperCase) strengthScore++;
    if (hasLowerCase) strengthScore++;
    if (hasDigits) strengthScore++;
    if (hasSpecialCharacters) strengthScore++;

    // Evaluation de la force selon le score total
    if (strengthScore >= 5) {
      return 'Très fort';
    } else if (strengthScore >= 3) {
      return 'Moyen';
    } else {
      return 'Faible';
    }
  }

  final colorScheme = ColorScheme.fromSeed(seedColor: Color(0xFF007BFF));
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
          title: Text('Calculateur de force'),
       //   backgroundColor: colorScheme.primary,
        ),
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                Image.asset(
                  "assets/k.png",
                  height: 200,
                  color:isDarkMode?Colors.white : null ,
                ),
                TextField(
                  onChanged: _calculateStrength,
                  decoration: InputDecoration(
                    labelText: 'Entrez votre mot de passe',
                    border: OutlineInputBorder(),
                  ),
                  // obscureText: true,
                ),
                SizedBox(height: 20),
                Text(
                  'Force du mot de passe :',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 10),
                Text(
                  _strengthMessage,
                  style: TextStyle(
                      fontSize: 24, color: _getStrengthColor(_strengthMessage)),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Color _getStrengthColor(String strength) {
    switch (strength) {
      case 'Très faible':
        return Colors.red;
      case 'Faible':
        return Colors.orange;
      case 'Moyen':
        return Colors.yellow;
      case 'Très fort':
        return Colors.green;
      default:
        return Colors.black;
    }
  }
}
