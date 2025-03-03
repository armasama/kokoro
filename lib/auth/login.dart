// // ignore_for_file: prefer_const_constructors

// ignore_for_file: prefer_const_constructors

import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:generateur_mdp/Home/HomePage.dart' as cs;
import 'package:generateur_mdp/Home/HomePage.dart';
import 'package:generateur_mdp/auth/forgotPassword.dart';
import 'package:generateur_mdp/config/appColors.dart';
import 'package:generateur_mdp/config/theme_provider.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LoginScreen extends StatefulWidget {
  @override
  _LoginScreenState createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController passwordController = TextEditingController();
  String? passwordHint;
  String? errorText;

  @override
  void initState() {
    super.initState();
    // checkIfLoggedIn(); // Décommenté
    loadPasswordHint();
   // _startInactivityTimer();
  }

//   Timer? _inactivityTimer;

// // Démarre le timer d'inactivité
//   void _startInactivityTimer() {
//     _inactivityTimer = Timer(Duration(minutes: 3), _redirectToLogin);
//   }

  // Rediriger vers Login après 3 minutes d'inactivité
  void _redirectToLogin() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setBool('isLoggedIn', false);
    Navigator.pushReplacement(
        context, MaterialPageRoute(builder: (context) => LoginScreen()));
  }

  Future<void> loadPasswordHint() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      passwordHint = prefs.getString('hint');
    });
  }

  // Vérifier la connexion
  Future<void> checkLogin() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? storedPassword = prefs.getString('password');

    if (passwordController.text == storedPassword) {
      await prefs.setBool('isLoggedIn', true);
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => HomePage()),
      );
    } else {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text("Mot de passe incorrect")));
    }
  }

  bool _isPasswordVisible = false;
  bool _isIndiceVisible = false;

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    bool isDarkMode = themeProvider.themeMode == ThemeMode.dark;
    return PopScope(
      canPop: false,
      onPopInvoked: (didPop) {
        if (Platform.isIOS) {
          exit(0);
        } else if (Platform.isAndroid) {
          SystemNavigator.pop();
        }
      },
      child: Scaffold(
        backgroundColor:isDarkMode?Colors.black: cs.colorScheme.primary,
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(30.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Connexion',
                  style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Colors.white),
                ),
                SizedBox(height: 10),
                Text(
                  'Content de vous revoir',
                  style: TextStyle(fontSize: 16, color: Colors.white),
                ),
                SizedBox(height: 30),
                TextField(
                  controller: passwordController,
                  obscureText: !_isPasswordVisible,
                  style: TextStyle(
    color: isDarkMode ? Colors.black : Colors.black, // Couleur du texte
  ),
                  decoration: InputDecoration(
                    prefixIcon: Icon(Icons.lock,
                        color: isDarkMode? Colors.black :Theme.of(context).colorScheme.primary),
                    suffixIcon: GestureDetector(
                      onTap: () {
                        setState(() {
                          _isPasswordVisible = !_isPasswordVisible;
                        });
                      },
                      child: Icon(
                        _isPasswordVisible
                            ? Icons.visibility
                            : Icons.visibility_off,
                        color:isDarkMode? Colors.black : Colors.grey,
                      ),
                    ),
                    hintText: 'Mot de passe',
               hintStyle: TextStyle(
      color: isDarkMode ? Colors.grey[400] : Colors.grey, // Couleur du texte d'indice
    ),
                    filled: true,
                    fillColor: isDarkMode ? Colors.white : Colors.green[50],
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
                SizedBox(height: 10),
                TextButton(
                  onPressed: () {
                    Navigator.of(context).push(
                        MaterialPageRoute(builder: (_) => ForgotPasswordPage()));
                  },
                  child: Text("Mot de passe oublié ?",
                      style: TextStyle(color:isDarkMode ? Colors.white : AppColors.Ter)),
                ),
                passwordHint != null
                    ? Padding(
                        padding: const EdgeInsets.only(top: 8.0),
                        child: Column(
                          children: [
                            _isIndiceVisible
                                ? Text("Indice: $passwordHint",
                                    style: TextStyle(color: AppColors.Secon))
                                : Container(),
                            SizedBox(
                              //  width: double.infinity,
                              child: ElevatedButton(
                                onPressed: () {
                                  setState(() {
                                    _isIndiceVisible = true;
                                  });
                                },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor:isDarkMode ? Colors.white : AppColors.Ter,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                ),
                                child: Text("Afficher l'indice",
                                    style: TextStyle(fontSize: 18)),
                              ),
                            ),
                          ],
                        ),
                      )
                    : Container(),
                SizedBox(height: 10),
                errorText != null
                    ? Text(errorText!, style: TextStyle(color: Colors.red))
                    : Container(),
                SizedBox(height: 10),
                SizedBox(
                  //  width: double.infinity,
                  child: ElevatedButton(
                      onPressed: checkLogin,
                      style: ElevatedButton.styleFrom(
                        backgroundColor:isDarkMode ? Colors.white : AppColors.Ter,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      child:
                          Text("Se connecter", style: TextStyle(fontSize: 18))),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
