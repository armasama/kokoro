// ignore_for_file: prefer_const_constructors

import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:generateur_mdp/auth/login.dart';
import 'package:generateur_mdp/categoryPassW/banqueFin/listBanPage.dart';
import 'package:generateur_mdp/main.dart';
import 'package:generateur_mdp/model/inactive.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:intl/intl.dart';

class AddBanPage extends StatefulWidget {
  @override
  _AddBanPageState createState() => _AddBanPageState();
}

class _AddBanPageState extends State<AddBanPage> with RouteAware {
  final TextEditingController _intituleController = TextEditingController();
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();


 @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    routeObserver.subscribe(this, ModalRoute.of(context)!);
    InactivityHandler().startTimer(context);
  }

  @override
  void dispose() {
    _intituleController.dispose();
    _usernameController.dispose();
    _passwordController.dispose();
     routeObserver.unsubscribe(this);
     InactivityHandler().stopTimer();
    _resetInactivityTimer();
    super.dispose();
  }

@override
  void initState() {
    // TODO: implement initState
     InactivityHandler().stopTimer();
      print("timer stop");
    _resetInactivityTimer();
    super.initState();
  }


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


  String generatedPassword = '';
  bool useLowerCase = true;
  bool useUpperCase = true;
  bool useNumbers = true;
  bool useSpecialChars = true;
  double passwordLength = 12;

 

  String _generatePassword() {
    String lowerCaseChars = 'abcdefghijklmnopqrstuvwxyz';
    String upperCaseChars = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ';
    String numberChars = '0123456789';
    String specialChars = '!@#\$%^&*()_+[]{}';

    String chars = '';
    if (useLowerCase) chars += lowerCaseChars;
    if (useUpperCase) chars += upperCaseChars;
    if (useNumbers) chars += numberChars;
    if (useSpecialChars) chars += specialChars;

    if (chars.isEmpty) return 'Sélectionnez au moins une option';

    Random random = Random.secure();
    return List.generate(passwordLength.toInt(),
        (index) => chars[random.nextInt(chars.length)]).join();
  }

  Future<void> _saveDataB() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String formattedDate =
        DateFormat('dd-MM-yyyy – kk:mm').format(DateTime.now());

    List<String> ban = prefs.getStringList('ban') ?? [];
    String banData =
        '${_intituleController.text} - ${_usernameController.text} - $generatedPassword - $formattedDate';
    ban.add(banData);

    await prefs.setStringList('ban', ban);
    print('Compte enregistré: $banData');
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
        appBar: AppBar(
          title: Text('Ajouter un Compte'),
          actions: [
            IconButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => ListBanPage()),
                  );
                },
                icon: Icon(Icons.list))
          ],
        ),
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              children: [
                TextField(
                  controller: _intituleController,
                  decoration: InputDecoration(
                    labelText: 'Intitulé (ex : Ecobank)',
                    border: OutlineInputBorder(),
                  ),
                ),
                SizedBox(height: 20),
                TextField(
                  controller: _usernameController,
                  decoration: InputDecoration(
                    labelText: 'Nom d’utilisateur',
                    border: OutlineInputBorder(),
                  ),
                ),
                SizedBox(height: 20),
                TextField(
                  controller: _passwordController..text = generatedPassword,
                  readOnly: true,
                  decoration: InputDecoration(
                    labelText: 'Mot de passe généré',
                    border: OutlineInputBorder(),
                  ),
                ),
                SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Minuscules'),
                    Switch(
                      value: useLowerCase,
                      onChanged: (value) {
                        setState(() {
                          useLowerCase = value;
                        });
                      },
                    ),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Majuscules'),
                    Switch(
                      value: useUpperCase,
                      onChanged: (value) {
                        setState(() {
                          useUpperCase = value;
                        });
                      },
                    ),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Chiffres'),
                    Switch(
                      value: useNumbers,
                      onChanged: (value) {
                        setState(() {
                          useNumbers = value;
                        });
                      },
                    ),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Caractères spéciaux'),
                    Switch(
                      value: useSpecialChars,
                      onChanged: (value) {
                        setState(() {
                          useSpecialChars = value;
                        });
                      },
                    ),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Longueur : ${passwordLength.toInt()}'),
                    Slider(
                      value: passwordLength,
                      min: 10,
                      max: 60,
                      divisions: 16,
                      label: passwordLength.toInt().toString(),
                      onChanged: (value) {
                        setState(() {
                          passwordLength = value;
                        });
                      },
                    ),
                  ],
                ),
                SizedBox(height: 20),
                ElevatedButton(
                  onPressed: () {
                    InactivityHandler().userInteraction(context);
                    setState(() {
                      generatedPassword = _generatePassword();
                      _passwordController.text = generatedPassword;
                       _resetInactivityTimer();
            print("timer annuler quiz quest");
                    });

                  
                  },
                  child: Text('Générer le mot de passe'),
                ),
                SizedBox(height: 20),
                ElevatedButton(
                  onPressed: () {
                    if (_intituleController.text.isNotEmpty &&
                        _usernameController.text.isNotEmpty &&
                        generatedPassword.isNotEmpty) {
                      _saveDataB();
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => ListBanPage()),
                      );
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                            content: Text('Veuillez remplir tous les champs')),
                      );
                    }
                  },
                  child: Text('Enregistrer et retourner à la liste'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
