// ignore_for_file: prefer_const_constructors

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:generateur_mdp/auth/login.dart';
import 'package:generateur_mdp/categoryPass.dart';
import 'package:generateur_mdp/main.dart';
import 'package:generateur_mdp/model/inactive.dart';
import 'package:shared_preferences/shared_preferences.dart';

class PasswordListPage extends StatefulWidget {
  @override
  _PasswordListPageState createState() => _PasswordListPageState();
}

class _PasswordListPageState extends State<PasswordListPage> with RouteAware {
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

  List<String> mdps = [];

  @override
  void initState() {
    super.initState();
    InactivityHandler().stopTimer();
    _loadPasswords();
  }

  // Fonction pour charger les mots de passe enregistrés
  Future<void> _loadPasswords() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      mdps = prefs.getStringList('mdp') ?? [];
    });
    // Debug: Vérification du chargement
    print("Chargement des mots de passe: $mdps");
  }

  // Fonction pour supprimer un mot de passe spécifique
  Future<void> _deletePassword(int index) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      mdps.removeAt(index);
    });
    await prefs.setStringList('mdp', mdps);
  }

  Future<void> _copyToClipboard(String password) async {
    await Clipboard.setData(ClipboardData(text: password));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Mot de passe copié')),
    );
  }

  @override
  Widget build(BuildContext context) {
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
        appBar: AppBar(title: Center(child: Text('Liste des mots de passe'))),
        body: mdps.isEmpty
            ? Center(child: Text('Aucun mot de passe enregistré'))
            : ListView.builder(
                itemCount: mdps.length,
                itemBuilder: (context, index) {
                  // Récupération du mot de passe et de la date depuis la chaîne
                  final passwordData = mdps[index].split(' - ');
                  final password = passwordData[0];
                  final date = passwordData.length > 1 ? passwordData[1] : '';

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
                    child: ListTile(
                      leading: IconButton(
                          onPressed: () {
                            _copyToClipboard(password);
                          },
                          icon: Icon(
                            Icons.copy,
                            color: colorScheme.primary,
                          )),
                      title: Text(
                        password,
                        style: TextStyle(color: Colors.black),
                      ),
                      subtitle: Text('Utilisé le: $date'),
                      trailing: IconButton(
                        icon: Icon(Icons.delete, color: Colors.red),
                        onPressed: () {
                          _deletePassword(index);
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text('Mot de passe supprimé')),
                          );
                        },
                      ),
                    ),
                  );
                },
              ),
      ),
    );
  }
}
