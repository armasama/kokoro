import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:generateur_mdp/auth/login.dart';
import 'package:generateur_mdp/categoryPassW/emails/accountPage.dart';
import 'package:generateur_mdp/main.dart';
import 'package:generateur_mdp/model/inactive.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:intl/intl.dart';

class AddEmailPage extends StatefulWidget {
  @override
  _AddEmailPageState createState() => _AddEmailPageState();
}

class _AddEmailPageState extends State<AddEmailPage> with RouteAware {
  final TextEditingController _intituleController = TextEditingController();
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  String generatedPassword = '';
  bool isPassword = true; // true pour mot de passe, false pour phrase de passe
  bool useLowerCase = true;
  bool useUpperCase = true;
  bool useNumbers = true;
  bool useSpecialChars = true;
  double passwordLength = 12;
  double passphraseLength = 5; // Longueur par défaut de la phrase de passe

  // Liste de mots pour la génération de phrases de passe
 List<String> wordList = [
  'baobab', 'djembe', 'kora', 'makossa', 'savanes', 'éléphant', 'lion', 'tigre', 'cheval', 'serpent','bénin',
  'brousse', 'amitié', 'mango', 'café', 'cacao', 'pomme', 'banane', 'pêche', 'village', 'marché',
  'pyramides', 'fleur', 'arbre', 'océan', 'rêve', 'art', 'danse', 'rituel', 'caravane', 'bambou',
  'dakar', 'abidjan', 'kinshasa', 'ouagadougou', 'lagos', 'nairobi', 'zanzibar', 'cotonou', 'tunis',
  'soudan', 'togo', 'ghana', 'mali', 'niger', 'afrique', 'soudanais', 'khartoum', 'kigali', 'dar es salaam',
  'selassie', 'mandela', 'kwame', 'thabo', 'yekatit', 'mansa', 'ouattara', 'diouf', 'youssou', 'koffi',
  'cheikh', 'kouyaté', 'diop', 'sankara', 'touré', 'bouaké', 'boubacar', 'mbappé', 'awotwi', 'musa', 
  'conakry', 'femi', 'wahu', 'shaka', 'somali', 'africain', 'nouakchott', 'kente', 'kompa', 'sabar', 'jazz',
  'dakar', 'griot', 'koulibaly', 'koffi', 'sissé', 'goma', 'kinshasa', 'télévision', 'baskets', 'sable',
  'foyer', 'réunion', 'fête', 'safaris', 'paix', 'union', 'espoir', 'béton', 'volta', 'guépard', 'soudanais',
  'zulu', 'kigali', 'kerekou', 'femme', 'boubou', 'ouest', 'africaine', 'mohammed', 'cheikh', 'salam',
  'kamara', 'george', 'katana', 'félix', 'bakary', 'emmanuelle', 'safi', 'tamara', 'espoir', 'merveille', 'safaris'
];

  // Variables pour gérer le timer d'inactivité
  Timer? _inactivityTimer;
  DateTime _lastActivityTime = DateTime.now();

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    routeObserver.subscribe(this, ModalRoute.of(context)!);
    _startInactivityTimer();
  }

  void _resetInactivityTimer() {
    _lastActivityTime = DateTime.now();
    _inactivityTimer?.cancel();
    _startInactivityTimer();
  }

  void _startInactivityTimer() {
    _inactivityTimer = Timer(Duration(minutes: 3), _checkInactivity);
  }

  void _checkInactivity() {
    if (DateTime.now().difference(_lastActivityTime) >= Duration(minutes: 3)) {
      _redirectToLogin();
    } else {
      _startInactivityTimer();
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
  void dispose() {
    _intituleController.dispose();
    _usernameController.dispose();
    _passwordController.dispose();
    routeObserver.unsubscribe(this);
    _inactivityTimer?.cancel();
    super.dispose();
  }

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

    if (isPassword) {
      return List.generate(passwordLength.toInt(),
          (index) => chars[random.nextInt(chars.length)]).join();
    } else {
      String phrase = List.generate(passphraseLength.toInt(),
              (index) => wordList[random.nextInt(wordList.length)])
          .join(' ');

      // Ajout d'un chiffre ou caractère spécial aléatoire à la fin de la phrase
      if (useNumbers || useSpecialChars) {
        String additionalChars = '';
        if (useNumbers) additionalChars += numberChars;
        if (useSpecialChars) additionalChars += specialChars;

        phrase += ' ' + additionalChars[random.nextInt(additionalChars.length)];
      }

      return phrase;
    }
  }

  Future<void> _saveEmailData() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String formattedDate =
        DateFormat('dd-MM-yyyy – kk:mm').format(DateTime.now());

    List<String> emails = prefs.getStringList('emails') ?? [];
    String emailData =
        '${_intituleController.text} - ${_usernameController.text} - $generatedPassword - $formattedDate';
    emails.add(emailData);

    await prefs.setStringList('emails', emails);
    print('Compte enregistré: $emailData');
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
     //   backgroundColor:  isDarkMode ? Colors.white : Colors.black,
        appBar: AppBar(
          title: Text('Ajouter un Email'),
          actions: [
            IconButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => EmailAccountsPage()),
                );
              },
              icon: Icon(Icons.list),
            ),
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
                    labelText: 'Intitulé (ex : Gmail)',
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

                // Choix entre mot de passe et phrase de passe
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Radio<bool>(
                      value: true,
                      groupValue: isPassword,
                      onChanged: (value) {
                        setState(() {
                          isPassword = value!;
                        });
                      },
                    ),
                    Text('Mot de passe'),
                    Radio<bool>(
                      value: false,
                      groupValue: isPassword,
                      onChanged: (value) {
                        setState(() {
                          isPassword = value!;
                        });
                      },
                    ),
                    Text('Phrase de passe'),
                  ],
                ),

                // Widgets Switch pour les options de personnalisation
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Minuscules'),
                    Switch(
                      value: useLowerCase,
                      onChanged: isPassword ? (value) {
                        setState(() {
                          useLowerCase = value;
                        });
                      } : null,
                    ),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Majuscules'),
                    Switch(
                      value: useUpperCase,
                      onChanged: isPassword ? (value) {
                        setState(() {
                          useUpperCase = value;
                        });
                      } : null,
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
                    Text('Longueur : ${isPassword ? passwordLength.toInt() : passphraseLength.toInt()}'),
                    Slider(
                      value: isPassword ? passwordLength : passphraseLength,
                      min: isPassword ? 10 : 3,
                      max: isPassword ? 60 : 10,
                      divisions: isPassword ? 16 : 7,
                      label: (isPassword ? passwordLength : passphraseLength).toInt().toString(),
                      onChanged: (value) {
                        setState(() {
                          if (isPassword) {
                            passwordLength = value;
                          } else {
                            passphraseLength = value;
                          }
                        });
                      },
                    ),
                  ],
                ),
                SizedBox(height: 20),
                ElevatedButton(
                  onPressed: () {
                    setState(() {
                      generatedPassword = _generatePassword();
                      _passwordController.text = generatedPassword;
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
                      _saveEmailData();
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => EmailAccountsPage()),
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
