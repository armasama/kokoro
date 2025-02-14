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
  // Variables pour gérer le timer d'inactivité
  Timer? _inactivityTimer;
  DateTime _lastActivityTime = DateTime.now();

  // Variables pour les mots de passe
  String genMdp = '';
  String vide = '';
  final TextEditingController _controller = TextEditingController();

  // Options de personnalisation
  bool useLowerCase = true;
  bool useUpperCase = true;
  bool useNumbers = true;
  bool useSpecialChars = true;
  
  // Longueurs personnalisées
  double passwordLength = 12;
  double passphraseLength = 5; // Longueur par défaut de la phrase de passe

  // Type de génération
  bool isPassword = true; // true pour mot de passe, false pour phrase de passe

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


  @override
  void initState() {
    super.initState();
    InactivityHandler().stopTimer();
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
      // Génération d'un mot de passe
      return List.generate(passwordLength.toInt(),
          (index) => chars[random.nextInt(chars.length)]).join();
    } else {
      // Génération d'une phrase de passe
      String phrase = List.generate(passphraseLength.toInt(),
              (index) => wordList[random.nextInt(wordList.length)])
          .join(' ');

      // Ajout de chiffres et de caractères spéciaux à la phrase
      if (useNumbers || useSpecialChars) {
        String additionalChars = '';
        if (useNumbers) additionalChars += numberChars;
        if (useSpecialChars) additionalChars += specialChars;

        // Ajout d'un chiffre ou caractère spécial aléatoire à la fin de la phrase
        phrase += ' ' + additionalChars[random.nextInt(additionalChars.length)];
      }

      return phrase;
    }
  }

  Future<void> _savePassword() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String formattedDate = DateFormat('dd-MM-yyyy – kk:mm').format(DateTime.now());
    List<String> mdps = prefs.getStringList('mdp') ?? [];
    mdps.add('$genMdp - $formattedDate');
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
        _resetInactivityTimer();
        InactivityHandler().userInteraction(context);
      },
      child: Scaffold(
        appBar: AppBar(title: Center(child: Text('Générateur Rapide'))),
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
                        icon: Icon(Icons.copy, color: colorScheme.primary)),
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

                // Désactiver les switches pour majuscules et minuscules si phrase de passe est sélectionnée
                if (isPassword) ...[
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
                ],

                // Slider pour définir la longueur du mot de passe
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Column(
                      children: [
                        Text('Longueur Mot de passe : ${passwordLength.toInt()}'),
                           Slider(
                      value: passwordLength,
                      min: 8,
                      max: 60,
                      divisions: 52,
                      label: passwordLength.toInt().toString(),
                      onChanged: isPassword ? (value) {
                        setState(() {
                          passwordLength = value;
                        });
                      } : null,
                    ),
                      ],
                    ),
                 
                  ],
                ),

                // Slider pour définir la longueur de la phrase de passe
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Column(
                      children: [
                        Text('Longueur Phrase : ${passphraseLength.toInt()} mots'),
                        Slider(
                      value: passphraseLength,
                      min: 3,
                      max: 5,
                      divisions: 2,
                      label: passphraseLength.toInt().toString(),
                      onChanged: !isPassword ? (value) {
                        setState(() {
                          passphraseLength = value;
                        });
                      } : null,
                    ),
                      ],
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
                    SharedPreferences prefs = await SharedPreferences.getInstance();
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

