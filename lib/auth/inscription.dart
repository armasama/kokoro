// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:generateur_mdp/auth/login.dart';
import 'package:generateur_mdp/config/appColors.dart';
import 'package:generateur_mdp/politiqueConfidentialite.dart';
import 'package:shared_preferences/shared_preferences.dart';

final colorScheme = ColorScheme.fromSeed(seedColor: Color(0xFF007BFF));

class RegisterScreen extends StatefulWidget {
  @override
  _RegisterScreenState createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();
  final TextEditingController firstNameController = TextEditingController();
  final TextEditingController lastNameController = TextEditingController();
  final TextEditingController hintController = TextEditingController();
  final TextEditingController answerController = TextEditingController();

  String? selectedQuestion;
  bool agreeToPolicy = false;
  String errorText = '';
  String passwordStrength = '';
  bool isPasswordVisible = false;
  bool isConfirmPasswordVisible = false;

  // Liste des questions de sécurité
  List<String> questions = [
    'Quel est votre animal préféré ?',
    'Quelle est votre couleur préférée ?',
    'Quel est le nom de votre première école ?',
    'Quel est le nom de votre meilleur ami d\'enfance ?',
    'Quel est le nom de votre premier amour ?',
  ];

  // Fonction pour évaluer la force du mot de passe
  String evaluatePasswordStrength(String password) {
    if (password.length < 8) {
      return 'Faible';
    }
    bool hasUppercase = password.contains(RegExp(r'[A-Z]'));
    bool hasLowercase = password.contains(RegExp(r'[a-z]'));
    bool hasDigits = password.contains(RegExp(r'[0-9]'));
    bool hasSpecialCharacters =
        password.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]'));

    int strengthCount = 0;
    if (hasUppercase) strengthCount++;
    if (hasLowercase) strengthCount++;
    if (hasDigits) strengthCount++;
    if (hasSpecialCharacters) strengthCount++;

    if (strengthCount >= 3) {
      return 'Fort';
    } else if (strengthCount == 2) {
      return 'Moyen';
    } else {
      return 'Faible';
    }
  }

  // Vérifie si le mot de passe est fort
  bool isPasswordStrong(String password) {
    return evaluatePasswordStrength(password) == 'Fort';
  }

  Future<void> saveUserData() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString('name', firstNameController.text);
    await prefs.setString('lname', lastNameController.text);
    await prefs.setString('password', passwordController.text);
    await prefs.setString('hint', hintController.text);
    await prefs.setString('securityQuestion', selectedQuestion!);
    await prefs.setString('securityAnswer', answerController.text);
  }

  // void register() async {
  //   if (!isPasswordStrong(passwordController.text)) {
  //     setState(() {
  //       errorText = "Le mot de passe doit être fort.";
  //     });
  //     return; // Ne pas continuer si le mot de passe n'est pas fort
  //   }

  //   if (passwordController.text != confirmPasswordController.text) {
  //     setState(() {
  //       errorText = "Les mots de passe ne sont pas identiques.";
  //     });
  //   } else if (firstNameController.text == "" ||
  //       lastNameController.text == "") {
  //     setState(() {
  //       errorText = "Entrez votre nom et votre prénom";
  //     });
  //   } else if (passwordController.text == "" ||
  //       confirmPasswordController.text == "") {
  //     setState(() {
  //       errorText = "Entrez le mot de passe";
  //     });
  //   } else if (hintController.text.isEmpty) {
  //     setState(() {
  //       errorText = "Veuillez entrer l'indice.";
  //     });
  //   } else if (selectedQuestion == null) {
  //     setState(() {
  //       errorText = "Veuillez sélectionner une question de sécurité.";
  //     });
  //   } else if (answerController.text.isEmpty) {
  //     setState(() {
  //       errorText = "Veuillez répondre à la question de sécurité.";
  //     });
  //   } else if (!agreeToPolicy) {
  //     setState(() {
  //       errorText = "Vous devez accepter la politique de confidentialité.";
  //     });
  //   } else {
  //     setState(() {
  //       errorText = '';
  //     });
  //     // Enregistrer l'utilisateur dans SharedPreferences
  //     await saveUserData();

  //     // Marquer que l'utilisateur est connecté
  //     SharedPreferences prefs = await SharedPreferences.getInstance();
  //     await prefs.setBool('isLoggedIn', true);

  //     // Naviguer vers la page de connexion (LoginScreen)
  //     Navigator.of(context).pushReplacement(
  //       MaterialPageRoute(builder: (context) => LoginScreen()),
  //     );
  //     ScaffoldMessenger.of(context).showSnackBar(
  //       SnackBar(content: Text('Inscription réussie !')),
  //     );
  //   }
  // }

  void register() async {
    // Vérification des champs requis
    if (firstNameController.text.isEmpty ||
        lastNameController.text.isEmpty ||
        passwordController.text.isEmpty ||
        confirmPasswordController.text.isEmpty ||
        hintController.text.isEmpty ||
        selectedQuestion == null ||
        answerController.text.isEmpty ||
        !agreeToPolicy) {
      setState(() {
        errorText = "Veuillez remplir tous les champs obligatoires.";
      });
      return;
    }

    // Vérification de la force du mot de passe
    if (!isPasswordStrong(passwordController.text)) {
      setState(() {
        errorText = "Le mot de passe doit être fort.";
      });
      return; // Ne pas continuer si le mot de passe n'est pas fort
    }

    // Vérification de la correspondance des mots de passe
    if (passwordController.text != confirmPasswordController.text) {
      setState(() {
        errorText = "Les mots de passe ne sont pas identiques.";
      });
      return;
    }

    // Enregistrer l'utilisateur dans SharedPreferences
    await saveUserData();

    // Marquer que l'utilisateur est connecté
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setBool('isLoggedIn', true);

    // Naviguer vers la page de connexion (LoginScreen)
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (context) => LoginScreen()),
    );
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Inscription réussie !'), backgroundColor: AppColors.Ter,),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: colorScheme.primary,
      body: Container(
        padding: EdgeInsets.symmetric(horizontal: 30),
        child: Center(
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                IconButton(
                  icon: Icon(Icons.arrow_back, color: colorScheme.primary),
                  onPressed: () {},
                ),
                Center(
                  child: Column(
                    children: [
                      Text(
                        'Inscription',
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: AppColors.Secon,
                        ),
                      ),
                      SizedBox(height: 5),
                      Text(
                        'Créez votre compte',
                        style: TextStyle(
                          fontSize: 16,
                          color: AppColors.Secon,
                        ),
                      ),
                      SizedBox(height: 30),
                    ],
                  ),
                ),
                TextField(
                  controller: firstNameController,
                  decoration: InputDecoration(
                    prefixIcon: Icon(Icons.person, color: colorScheme.primary),
                    hintText: 'Nom',
                    filled: true,
                    fillColor: Colors.green[50],
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
                SizedBox(height: 20),
                TextField(
                  controller: lastNameController,
                  decoration: InputDecoration(
                    prefixIcon: Icon(Icons.person, color: colorScheme.primary),
                    hintText: 'Prénom',
                    filled: true,
                    fillColor: Colors.green[50],
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
                SizedBox(height: 20),
                TextField(
                  controller: passwordController,
                  obscureText: !isPasswordVisible,
                  onChanged: (value) {
                    setState(() {
                      passwordStrength = evaluatePasswordStrength(value);
                    });
                  },
                  decoration: InputDecoration(
                    prefixIcon: Icon(Icons.lock, color: colorScheme.primary),
                    hintText: 'Mot de passe',
                    filled: true,
                    fillColor: Colors.green[50],
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide.none,
                    ),
                    suffixIcon: IconButton(
                      icon: Icon(
                        isPasswordVisible
                            ? Icons.visibility
                            : Icons.visibility_off,
                        color: colorScheme.primary,
                      ),
                      onPressed: () {
                        setState(() {
                          isPasswordVisible = !isPasswordVisible;
                        });
                      },
                    ),
                  ),
                ),
                SizedBox(height: 20),
                TextField(
                  controller: confirmPasswordController,
                  obscureText: !isConfirmPasswordVisible,
                  decoration: InputDecoration(
                    prefixIcon: Icon(Icons.lock, color: colorScheme.primary),
                    hintText: 'Confirmer mot de passe',
                    filled: true,
                    fillColor: Colors.green[50],
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide.none,
                    ),
                    suffixIcon: IconButton(
                      icon: Icon(
                        isConfirmPasswordVisible
                            ? Icons.visibility
                            : Icons.visibility_off,
                        color: colorScheme.primary,
                      ),
                      onPressed: () {
                        setState(() {
                          isConfirmPasswordVisible = !isConfirmPasswordVisible;
                        });
                      },
                    ),
                  ),
                ),
                SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Force du mot de passe : $passwordStrength',
                      style: TextStyle(
                        color: passwordStrength == 'Fort'
                            ? Colors.green
                            : passwordStrength == 'Moyen'
                                ? Colors.orange
                                : Colors.red,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Critères du mot de passe :',
                          style: TextStyle(
                              fontWeight: FontWeight.bold, color: Colors.white),
                        ),
                        Row(
                          children: [
                            Icon(Icons.check,
                                color: passwordController.text.length >= 8
                                    ? Colors.green
                                    : Colors.red),
                            SizedBox(width: 5),
                            Text(
                              'Au moins 8 caractères',
                              style: TextStyle(color: Colors.white),
                            ),
                          ],
                        ),
                        Row(
                          children: [
                            Icon(Icons.check,
                                color: passwordController.text
                                        .contains(RegExp(r'[A-Z]'))
                                    ? Colors.green
                                    : Colors.red),
                            SizedBox(width: 5),
                            Text('Au moins une majuscule',
                                style: TextStyle(color: Colors.white)),
                          ],
                        ),
                        Row(
                          children: [
                            Icon(Icons.check,
                                color: passwordController.text
                                        .contains(RegExp(r'[a-z]'))
                                    ? Colors.green
                                    : Colors.red),
                            SizedBox(width: 5),
                            Text('Au moins une minuscule',
                                style: TextStyle(color: Colors.white)),
                          ],
                        ),
                        Row(
                          children: [
                            Icon(Icons.check,
                                color: passwordController.text
                                        .contains(RegExp(r'[0-9]'))
                                    ? Colors.green
                                    : Colors.red),
                            SizedBox(width: 5),
                            Text('Au moins un chiffre',
                                style: TextStyle(color: Colors.white)),
                          ],
                        ),
                        Row(
                          children: [
                            Icon(Icons.check,
                                color: passwordController.text
                                        .contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]'))
                                    ? Colors.green
                                    : Colors.red),
                            SizedBox(width: 5),
                            Text('Au moins un caractère spécial',
                                style: TextStyle(color: Colors.white)),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
                SizedBox(height: 20),
                TextField(
                  controller: hintController,
                  decoration: InputDecoration(
                    prefixIcon: Icon(Icons.help, color: colorScheme.primary),
                    hintText: 'Indice mot de passe',
                    filled: true,
                    fillColor: Colors.green[50],
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
                SizedBox(height: 20),
                Container(
                  decoration: BoxDecoration(
                    color: Colors.green[50],
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: Colors.transparent),
                  ),
                  width: double.infinity,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 12.0),
                    child: DropdownButton<String>(
                      hint: Text(
                        'Question de sécurité',
                        style: TextStyle(color: Colors.black),
                      ),
                      value: selectedQuestion,
                      onChanged: (String? newValue) {
                        setState(() {
                          selectedQuestion = newValue;
                        });
                      },
                      isExpanded: true,
                      items: questions
                          .map<DropdownMenuItem<String>>((String value) {
                        return DropdownMenuItem<String>(
                          value: value,
                          child: Text(value),
                        );
                      }).toList(),
                      icon: Icon(
                        Icons.arrow_drop_down,
                        color: Colors.black,
                        size: 34,
                      ),
                      underline: SizedBox(),
                    ),
                  ),
                ),
                SizedBox(height: 20),
                TextField(
                  controller: answerController,
                  decoration: InputDecoration(
                    prefixIcon:
                        Icon(Icons.question_answer, color: colorScheme.primary),
                    hintText: 'Réponse à la question',
                    filled: true,
                    fillColor: Colors.green[50],
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
                SizedBox(height: 20),
                Row(
                  children: [
                    Checkbox(
                      value: agreeToPolicy,
                      onChanged: (value) {
                        setState(() {
                          agreeToPolicy = value!;
                        });
                      },
                      activeColor: AppColors.Ter,
                      focusColor: AppColors.Secon,
                      hoverColor: AppColors.Secon,
                      checkColor: AppColors.Secon,
                    ),
                    Expanded(
                      child: GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => PrivacyPolicyPage(
                                      onReturn: () {
                                        Navigator.pop(context);
                                      },
                                    )),
                          );
                        },
                        child: Text(
                          "J'accepte la politique de confidentialité",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            decoration: TextDecoration.underline,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 10),
                if (errorText.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 10.0),
                    child: Text(
                      textAlign: TextAlign.center,
                      errorText,
                      style: TextStyle(color: AppColors.Secon),
                    ),
                  ),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: register,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.Ter,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: Text(
                      "S'inscrire",
                      style: TextStyle(fontSize: 18),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
