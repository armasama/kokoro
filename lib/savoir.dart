// ignore_for_file: prefer_const_constructors

import 'dart:async';
import 'package:flutter/material.dart';
import 'package:generateur_mdp/auth/login.dart';
import 'package:generateur_mdp/main.dart';
import 'package:generateur_mdp/model/inactive.dart';
import 'package:generateur_mdp/config/theme_provider.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Savoir extends StatefulWidget {
  @override
  State<Savoir> createState() => _SavoirState();
}

class _SavoirState extends State<Savoir> with RouteAware {
  @override
  void initState() {
    // TODO: implement initState

    InactivityHandler().stopTimer();
    // _resetInactivityTimer();
    super.initState();
  }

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
    _resetInactivityTimer();
    super.dispose();
  }

  final List<String> facts = [
    "Le saviez-vous ? Les mots de passe faibles sont la première cause de piratage.",
    "Le saviez-vous ? Utiliser la double authentification réduit de 99% le risque de piratage.",
    "Le saviez-vous ? Un mot de passe de 12 caractères est 1000 fois plus sûr qu'un mot de passe de 8 caractères.",
    "Le saviez-vous ? Les mots de passe contenant des symboles sont plus sécurisés.",
    "Le saviez-vous ? Environ 80% des violations de données sont causées par des mots de passe faibles.",
    "Le saviez-vous ? Les mots de passe ne devraient jamais être partagés, même avec des amis.",
    "Le saviez-vous ? Les mots de passe doivent être changés régulièrement pour une sécurité accrue.",
    "Le saviez-vous ? Évitez d'utiliser des informations personnelles, comme votre date de naissance, dans vos mots de passe.",
    "Le saviez-vous ? Les gestionnaires de mots de passe peuvent aider à créer et à stocker des mots de passe forts.",
    "Le saviez-vous ? Les attaques par force brute peuvent tester des millions de mots de passe en quelques heures.",
    "Le saviez-vous ? Le mot de passe le plus courant est '123456'.",
    "Le saviez-vous ? Les caractères spéciaux augmentent la complexité d'un mot de passe.",
    "Le saviez-vous ? Un mot de passe doit avoir au moins 12 caractères pour être considéré comme sécurisé.",
    "Le saviez-vous ? Les mots de passe à phrases sont souvent plus faciles à retenir et plus sûrs.",
    "Le saviez-vous ? Ne jamais utiliser le même mot de passe pour plusieurs comptes.",
    "Le saviez-vous ? Les mots de passe stockés en clair sont vulnérables au piratage.",
    "Le saviez-vous ? Les pirates utilisent des techniques de phishing pour obtenir des mots de passe.",
    "Le saviez-vous ? Il existe des générateurs de mots de passe en ligne pour créer des mots de passe aléatoires.",
    "Le saviez-vous ? La sécurité des mots de passe est essentielle pour la protection des informations personnelles.",
    "Le saviez-vous ? Les mots de passe peuvent être protégés par cryptage pour plus de sécurité.",
    "Le saviez-vous ? Utiliser des mots de passe uniques pour chaque compte en ligne est recommandé.",
    "Le saviez-vous ? Les mots de passe de plus de 16 caractères sont considérés comme très sûrs.",
    "Le saviez-vous ? Les utilisateurs de mots de passe peuvent être victimes d'attaques par ingénierie sociale.",
    "Le saviez-vous ? Les mots de passe doivent être mémorisés et non écrits sur des post-it.",
    "Le saviez-vous ? Des phrases de passe peuvent être des alternatives efficaces aux mots de passe traditionnels.",
    "Le saviez-vous ? Les logiciels malveillants peuvent enregistrer vos frappes pour voler vos mots de passe.",
    "Le saviez-vous ? Les mots de passe avec des chiffres et des lettres en majuscule sont plus difficiles à deviner.",
    "Le saviez-vous ? Les générateurs de mots de passe aléatoires sont l'une des meilleures pratiques de sécurité.",
    "Le saviez-vous ? Évitez d'utiliser des mots courants ou des séquences de lettres comme 'abcd'.",
    "Le saviez-vous ? Les experts recommandent de changer les mots de passe tous les 3 à 6 mois.",
    "Le saviez-vous ? Les mots de passe peuvent être vulnérables aux attaques par dictionnaire.",
    "Le saviez-vous ? Une phrase de passe peut être plus facile à retenir qu'un mot de passe complexe.",
    "Le saviez-vous ? Les pirates peuvent utiliser des bases de données de mots de passe compromis pour des attaques.",
    "Le saviez-vous ? L'authentification biométrique est une alternative aux mots de passe traditionnels.",
    "Le saviez-vous ? La gestion des mots de passe est un élément crucial de la cybersécurité.",
    "Le saviez-vous ? Utiliser un mot de passe unique pour votre compte de messagerie est essentiel.",
    "Le saviez-vous ? Les mots de passe doivent être longs et aléatoires pour maximiser la sécurité.",
    "Le saviez-vous ? Les entreprises doivent former leurs employés sur les meilleures pratiques en matière de mots de passe.",
    "Le saviez-vous ? Les attaques de phishing sont en constante augmentation, rendant les mots de passe encore plus importants.",
    "Le saviez-vous ? Le partage de mots de passe entre collègues peut être dangereux.",
    "Le saviez-vous ? Les utilisateurs doivent toujours vérifier les URL avant de saisir leurs mots de passe.",
    "Le saviez-vous ? Les faux sites Web peuvent voler vos informations de connexion.",
    "Le saviez-vous ? Les mots de passe temporaires sont souvent utilisés pour des connexions à court terme.",
    "Le saviez-vous ? Les utilisateurs doivent être vigilants face aux courriels suspects demandant des mots de passe.",
    "Le saviez-vous ? Les mots de passe doivent être gardés secrets, même des proches.",
    "Le saviez-vous ? Les utilisateurs devraient envisager d'utiliser l'authentification à deux facteurs pour une sécurité accrue.",
    "Le saviez-vous ? Les mots de passe doivent être mémorisés plutôt que stockés sur des dispositifs non sécurisés.",
    "Le saviez-vous ? Les mots de passe qui utilisent des substitutions de caractères peuvent être plus sécurisés.",
    "Le saviez-vous ? Les générateurs de mots de passe peuvent créer des combinaisons impossibles à deviner.",
    "Le saviez-vous ? Une bonne stratégie de mot de passe commence par une compréhension des menaces.",
    "Le saviez-vous ? Les mots de passe sont la première ligne de défense contre le vol d'identité.",
    "Le saviez-vous ? Les violations de données peuvent exposer des millions de mots de passe à la fois.",
    "Le saviez-vous ? Les utilisateurs doivent rester informés des nouvelles menaces en matière de sécurité.",
    "Le saviez-vous ? Les mots de passe peuvent être réinitialisés, mais c'est un processus qui doit être sécurisé.",
    "Le saviez-vous ? Les mots de passe forts sont essentiels pour la protection des comptes de réseaux sociaux.",
    "Le saviez-vous ? Les utilisateurs doivent être prudents lorsqu'ils se connectent à des réseaux Wi-Fi publics.",
  ];

  // Variables pour gérer le timer d'inactivité
  Timer? _inactivityTimer;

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
          title: Text('Le Saviez-vous ?'),
          //  backgroundColor: colorScheme.primary,
        ),
        body: Container(
          color: isDarkMode
              ? Colors.black
              : Colors.lightBlue[50], // Couleur de fond
          child: SingleChildScrollView(
            child: Column(
              children: [
                // Section "Le saviez-vous ?"
                Padding(
                    padding:
                        const EdgeInsets.only(left: 15, right: 15, top: 10),
                    child: Image.asset(
                      "assets/s.png",
                      height: 120,
                    )),
                ListView.builder(
                  itemCount: facts.length,
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  itemBuilder: (context, index) {
                    return GestureDetector(
                      onTap: () {
                        InactivityHandler().userInteraction(context);
                        setState(() {
                          _resetInactivityTimer();
                          print("timer annuler quiz quest");
                        });
                      },
                      child: Card(
                        margin: EdgeInsets.all(8.0),
                        color: Colors.white,
                        elevation: 4, // Ombre pour les cartes
                        shape: RoundedRectangleBorder(
                          borderRadius:
                              BorderRadius.circular(10), // Coins arrondis
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Text(
                            facts[index],
                            style:
                                TextStyle(fontSize: 18, color: Colors.black87),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
