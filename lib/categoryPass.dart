import 'dart:async';
import 'package:flutter/material.dart';
import 'package:generateur_mdp/auth/login.dart';
import 'package:generateur_mdp/categoryPassW/banqueFin/addBanq.dart';
import 'package:generateur_mdp/categoryPassW/ecom/addEcom.dart';
import 'package:generateur_mdp/categoryPassW/emails/addEmail.dart';
import 'package:generateur_mdp/categoryPassW/reseauxSociaux/addReseau.dart';
import 'package:generateur_mdp/categoryPassW/streami/addStream.dart';
import 'package:generateur_mdp/main.dart'; 
import 'package:generateur_mdp/model/inactive.dart';
import 'package:generateur_mdp/config/theme_provider.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

final colorScheme = ColorScheme.fromSeed(seedColor: Color(0xFF007BFF));

class HomeGenerator extends StatefulWidget {
  @override
  State<HomeGenerator> createState() => _HomeGeneratorState();
}
 
class _HomeGeneratorState extends State<HomeGenerator> with RouteAware {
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
    // TODO: implement initState
    super.initState();
    InactivityHandler().stopTimer();
    // _loadInterstitialAd();
  }

  final List<Category> categories = [
    Category(
      title: 'Emails',
      icon: Icons.email,
      color: Colors.blue,
      navigateTo: AddEmailPage(),
    ),
    Category(
      title: 'Réseaux sociaux',
      icon: Icons.people,
      color: Colors.purple,
      navigateTo: AddReseauPage(),
    ),
    Category(
      title: 'Banque et finance',
      icon: Icons.account_balance,
      color: Colors.green,
      navigateTo: AddBanPage(),
    ),
    Category(
      title: 'E-commerce',
      icon: Icons.shopping_cart,
      color: Colors.orange,
      navigateTo: AddEcomPage(),
    ),
    Category(
      title: 'Services de streaming',
      icon: Icons.tv,
      color: Colors.red,
      navigateTo: AddSPage(),
    ),
  ];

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
        backgroundColor:isDarkMode ? Colors.black: colorScheme.primary,
        appBar: AppBar(
          title: Text('Catégories de mots de passe'),
          leading: IconButton(
              onPressed: () {
                Navigator.pop(context);
              },
              icon: Icon(Icons.arrow_back)),
        ),
        body: Padding(
          padding: const EdgeInsets.all(10.0),
          child: GridView.builder(
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2, // Deux cartes par ligne
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
              childAspectRatio: 3 / 2, // Aspect ratio des cartes
            ),
            itemCount: categories.length,
            itemBuilder: (context, index) {
              final category = categories[index];
              return GestureDetector(
                onTap: () {
                  setState(() {
                    _resetInactivityTimer();
                    print("timer annuler quiz");
                  });
                  InactivityHandler().userInteraction(context);
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => category.navigateTo!),
                  );
                },
                onPanUpdate: (details) {
                  InactivityHandler().userInteraction(context);
                  setState(() {
                    _resetInactivityTimer();
                    print("timer annuler quiz scrol");
                  });
                },
                child: Card(
                  color: category.color,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(category.icon, size: 40, color: Colors.white),
                      SizedBox(height: 10),
                      Text(
                        textAlign: TextAlign.center,
                        category.title!,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}

class Category {
  final String? title;
  final IconData? icon;
  final Color? color;
  final Widget? navigateTo;

  Category({
    this.title,
    this.icon,
    this.color,
    this.navigateTo,
  });
}
