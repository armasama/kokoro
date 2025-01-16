// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';

class PasswordStrengthCalculator extends StatefulWidget {
  @override
  _PasswordStrengthCalculatorState createState() => _PasswordStrengthCalculatorState();
}

class _PasswordStrengthCalculatorState extends State<PasswordStrengthCalculator> {
  String _password = '';
  String _strengthMessage = '';
  

  void _calculateStrength(String password) {
    setState(() {
      _password = password;
      _strengthMessage = _evaluatePasswordStrength(password);
    });
  }

 /*  String _evaluatePasswordStrength(String password) {
    if (password.isEmpty) {
      return 'Veuillez entrer un mot de passe';
    } else if (password.length < 6) {
      return 'Très faible';
    } else if (password.length < 10) {
      return 'Faible';
    } else {
      final hasUpperCase = password.contains(RegExp(r'[A-Z]'));
      final hasLowerCase = password.contains(RegExp(r'[a-z]'));
      final hasDigits = password.contains(RegExp(r'\d'));
      final hasSpecialCharacters = password.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]'));

      if (hasUpperCase && hasLowerCase && hasDigits && hasSpecialCharacters) {
        return 'Très fort';
      } else if ((hasUpperCase && hasLowerCase) || (hasUpperCase && hasDigits) || (hasLowerCase && hasDigits)) {
        return 'Moyen';
      } else {
        return 'Faible';
      }
    }
  } */
 String _evaluatePasswordStrength(String password) {
  if (password.isEmpty) {
    return 'Veuillez entrer un mot de passe';
  }
  
  // Critères de complexité
  final hasUpperCase = password.contains(RegExp(r'[A-Z]'));
  final hasLowerCase = password.contains(RegExp(r'[a-z]'));
  final hasDigits = password.contains(RegExp(r'\d'));
  final hasSpecialCharacters = password.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]'));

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
    return Scaffold(
      appBar: AppBar(
        title: Text('Calculateur de force'),
        backgroundColor: colorScheme.primary,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0), 
          child: Column(
            children: [
              Image.asset("assets/k.png", height: 200,),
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
                style: TextStyle(fontSize: 24, color: _getStrengthColor(_strengthMessage)),
              ),
            ],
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
