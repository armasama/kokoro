import 'dart:async';
import 'package:flutter/material.dart';
import 'package:generateur_mdp/auth/login.dart';

class InactivityHandler {
  static final InactivityHandler _instance = InactivityHandler._internal();
  factory InactivityHandler() => _instance;

  InactivityHandler._internal();

  Timer? _inactivityTimer;

  void startTimer(BuildContext context) {
    _resetTimer(context);
  }

  void _resetTimer(BuildContext context) {
    _inactivityTimer?.cancel();
    _inactivityTimer = Timer(const Duration(minutes: 3), () {
      _redirectToLogin(context);
    });
  }

  void userInteraction(BuildContext context) {
    _resetTimer(context);
  }

  void stopTimer() {
    _inactivityTimer?.cancel();
  }

  void _redirectToLogin(BuildContext context) {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => LoginScreen()),
    );
  }
}
