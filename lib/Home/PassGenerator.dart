import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:generateur_mdp/Home/liste_mdp.dart';
import 'package:generateur_mdp/auth/login.dart';
import 'package:generateur_mdp/main.dart';
import 'package:generateur_mdp/model/inactive.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:intl/intl.dart';
import 'package:flutter/services.dart';

class PassGeneratorPage extends StatefulWidget {
  @override
  _PassGeneratorPageState createState() => _PassGeneratorPageState();
}

class _PassGeneratorPageState extends State<PassGeneratorPage> with RouteAware {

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
    _controller.dispose();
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

  String genMdp = '';
  String vide = '';
  final TextEditingController _controller = TextEditingController();

  // Options de personnalisation
  bool useLowerCase = true;
  bool useUpperCase = true;
  bool useNumbers = true;
  bool useSpecialChars = true;
  double passwordLength = 12;



  String _generatePassword() {
    // Définition des groupes de caractères en fonction des switches
    String lowerCaseChars = 'abcdefghijklmnopqrstuvwxyz';
    String upperCaseChars = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ';
    String numberChars = '0123456789';
    String specialChars = '!@#\$%^&*()_+[]{}';

    String chars = '';
    if (useLowerCase) chars += lowerCaseChars;
    if (useUpperCase) chars += upperCaseChars;
    if (useNumbers) chars += numberChars;
    if (useSpecialChars) chars += specialChars;

    // Vérification pour éviter une génération sans caractères
    if (chars.isEmpty) return 'Sélectionnez au moins une option';

    // Génération du mot de passe
    Random random = Random.secure();
    return List.generate(passwordLength.toInt(),
        (index) => chars[random.nextInt(chars.length)]).join();
  }

  Future<void> _savePassword() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String formattedDate =
        DateFormat('dd-MM-yyyy – kk:mm').format(DateTime.now());
    List<String> mdps = prefs.getStringList('mdp') ?? [];
    mdps.add('$genMdp - $formattedDate');
    print('$genMdp - $formattedDate');
    await prefs.setStringList('mdp', mdps);
  }

  Future<void> _copyToClipboard(String password) async {
    await Clipboard.setData(ClipboardData(text: password));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Mot de passe copié')),
    );
  }

  final colorScheme = ColorScheme.fromSeed(seedColor: Color(0xFF007BFF));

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
        appBar: AppBar(title: Center(child: Text('Générateur Rapide'))),
        //  backgroundColor: colorScheme.primary,
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                TextField(
                  readOnly: true,
                  controller: _controller..text = genMdp,
                  decoration: InputDecoration(
                    prefixIcon: Icon(Icons.vpn_key, color: colorScheme.primary),
                    border: OutlineInputBorder(),
                    labelText: 'Mot de passe généré',
                    suffixIcon: IconButton(
                        onPressed: () {
                          if (genMdp.isNotEmpty) {
                            _copyToClipboard(genMdp);
                          }
                        },
                        icon: Icon(
                          Icons.copy,
                          color: colorScheme.primary,
                        )),
                  ),
                ),
                SizedBox(height: 20),
      
                // Widgets Switch pour les options de personnalisation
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
      
                // Slider pour définir la longueur du mot de passe
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Longueur : ${passwordLength.toInt()}'),
                    Slider(
                      value: passwordLength,
                      min: 10,
                      max: 60,
                      divisions: 25,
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
      
                // Bouton pour générer le mot de passe
                ElevatedButton(
                  style: ElevatedButton.styleFrom(minimumSize: Size(400, 40)),
                  onPressed: () {
                    setState(() {
                      genMdp = _generatePassword();
                      _controller.text = genMdp;
                    });
                  },
                  child: Text('Générer'),
                ),
                // SizedBox(height: 20),
      
                // Bouton pour enregistrer le mot de passe
                ElevatedButton(
                  style: ElevatedButton.styleFrom(minimumSize: Size(400, 40)),
                  onPressed: () {
                    _savePassword();
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Mot de passe enregistré')),
                    );
                    setState(() {
                      _controller.text = vide;
                    });
                  },
                  child: Text('Utiliser'),
                ),
      
                // Boutons pour accéder à la liste des mots de passe et supprimer
                ElevatedButton(
                  style: ElevatedButton.styleFrom(minimumSize: Size(400, 40)),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => PasswordListPage()),
                    );
                  },
                  child: Text('Voir les mots de passe enregistrés'),
                ),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(minimumSize: Size(400, 40)),
                  onPressed: () async {
                    SharedPreferences prefs =
                        await SharedPreferences.getInstance();
                    await prefs.remove('mdp');
                    ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('Mots de passe supprimés')));
                    setState(() {
                      genMdp = "";
                      _controller.clear();
                    });
                  },
                  child: Text('Tout supprimer'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
