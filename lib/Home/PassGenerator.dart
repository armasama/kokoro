// ignore_for_file: prefer_const_constructors

/* import 'dart:math';
import 'package:flutter/material.dart';
import 'package:generateur_mdp/liste_mdp.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:intl/intl.dart';

class PassGeneratorPage extends StatefulWidget {
  @override
  _PassGeneratorPageState createState() => _PassGeneratorPageState();
}

class _PassGeneratorPageState extends State<PassGeneratorPage> {
  String genMdp = '';
  final TextEditingController _controller = TextEditingController();

  // Options de personnalisation
  bool useLowerCase = true;
  bool useUpperCase = true;
  bool useNumbers = true;
  bool useSpecialChars = true;
  double passwordLength = 8;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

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
    return List.generate(passwordLength.toInt(), (index) => chars[random.nextInt(chars.length)]).join();
  }

  Future<void> _savePassword() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String formattedDate = DateFormat('dd-MM-yyyy – kk:mm').format(DateTime.now());
    List<String> mdps = prefs.getStringList('mdp') ?? [];
    mdps.add('$genMdp - $formattedDate');
        print("Enregistrement: $genMdp - $formattedDate");
    await prefs.setStringList('mdp', mdps);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Générateur de mot de passe')),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.vpn_key, size: 100, color: Colors.deepPurple),
            TextField(
              readOnly: true,
              controller: _controller..text = genMdp,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                labelText: 'Mot de passe généré',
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
                  min: 4,
                  max: 20,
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
            SizedBox(height: 20),

            // Bouton pour enregistrer le mot de passe
            ElevatedButton(
              style: ElevatedButton.styleFrom(minimumSize: Size(400, 40)),
              onPressed: () {
                if (genMdp.isNotEmpty) {
                  _savePassword();
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Mot de passe enregistré')),
                  );
                  setState(() {
                    genMdp = "";
                    _controller.clear();
                  });
                }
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
    );
  }
}
 */
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:generateur_mdp/Home/liste_mdp.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:intl/intl.dart';
import 'package:flutter/services.dart';

class PassGeneratorPage extends StatefulWidget {
  @override
  _PassGeneratorPageState createState() => _PassGeneratorPageState();
}

class _PassGeneratorPageState extends State<PassGeneratorPage> {
  String genMdp = '';
  String vide = '';
  final TextEditingController _controller = TextEditingController();

  // Options de personnalisation
  bool useLowerCase = true;
  bool useUpperCase = true;
  bool useNumbers = true;
  bool useSpecialChars = true;
  double passwordLength = 12;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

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
    return Scaffold(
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
    );
  }
}
