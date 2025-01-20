// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables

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
  String errorTextn = '';
   String errorTextp = '';
    String errorTextmp = '';
     String errorTextcp = '';
      String errorTexti = '';
      String errorTextq = '';
      String errorTextirq = '';
      String errorTextf = '';
       String errorTextmi = '';
        String errorTextpc = '';
  String passwordStrength = '';
  bool isPasswordVisible = false;
  bool isConfirmPasswordVisible = false;

  List<String> questions = [
    'Quel est votre animal préféré ?',
    'Quelle est votre couleur préférée ?',
    'Quel est le nom de votre première école ?',
    'Quel est le nom de votre meilleur ami d\'enfance ?',
    'Quel est le nom de votre premier amour ?',
  ];


  Widget labelWithAsterisk(String labelText) {
  return RichText(
    text: TextSpan(
      text: labelText,
      style: TextStyle(
        color: Colors.white,
        fontSize: 16,
      ),
      children: [
        TextSpan(
          text: ' *',
          style: TextStyle(
            color: Colors.red,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    ),
  );
}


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

  void register() async {

    resetErrorMessages() ;
  // Vérification des champs requis
  if (firstNameController.text.isEmpty) {
    setState(() {
      errorTextn = "Champ vide.";
    });
    SharedPreferences prefs = await SharedPreferences.getInstance();
  await prefs.setBool('isRegistered', false);
    return;
  }
  if (lastNameController.text.isEmpty) {
    setState(() {
      errorTextp = "Champ vide.";
    });
     SharedPreferences prefs = await SharedPreferences.getInstance();
  await prefs.setBool('isRegistered', false);
    return;
  }
  if (passwordController.text.isEmpty) {
    setState(() {
      errorTextmp = "Champ vide.";
    });
     SharedPreferences prefs = await SharedPreferences.getInstance();
  await prefs.setBool('isRegistered', false);
    return;
  }
  if (confirmPasswordController.text.isEmpty) {
    setState(() {
      errorTextcp = "Champ vide.";
    });
     SharedPreferences prefs = await SharedPreferences.getInstance();
  await prefs.setBool('isRegistered', false);
    return;
  }
    // Vérification de la correspondance des mots de passe
  if (passwordController.text != confirmPasswordController.text) {
    setState(() {
      errorTextmi = "Les mots de passe ne sont pas identiques.";
    });
     SharedPreferences prefs = await SharedPreferences.getInstance();
  await prefs.setBool('isRegistered', false);
    return;
  }
  if (hintController.text.isEmpty) {
    setState(() {
      errorTexti = "Champ vide.";
    });
     SharedPreferences prefs = await SharedPreferences.getInstance();
  await prefs.setBool('isRegistered', false);
    return;
  }
  if (selectedQuestion == null) {
    setState(() {
      errorTextq = "Sélectionner une question.";
    });
     SharedPreferences prefs = await SharedPreferences.getInstance();
  await prefs.setBool('isRegistered', false);
    return;
  }
  if (answerController.text.isEmpty) {
    setState(() {
      errorTextirq = "Champ vide.";
    });
     SharedPreferences prefs = await SharedPreferences.getInstance();
  await prefs.setBool('isRegistered', false);
    return;
  }
   if (agreeToPolicy == false) {
    setState(() {
      errorTextpc = "Acceptez la politique de confidentialité";
    });
     SharedPreferences prefs = await SharedPreferences.getInstance();
  await prefs.setBool('isRegistered', false);
    return;
  }
  

  // Vérification de la force du mot de passe
  if (!isPasswordStrong(passwordController.text)) {
    setState(() {
      errorTextf = "Le mot de passe doit être fort.";
    });
     SharedPreferences prefs = await SharedPreferences.getInstance();
  await prefs.setBool('isRegistered', false);
    return;
  }



  // Si toutes les vérifications passent, procéder à l'enregistrement
  await saveUserData();

  SharedPreferences prefs = await SharedPreferences.getInstance();
  await prefs.setBool('isRegistered', true); // Marque que l'utilisateur est inscrit

  Navigator.pushReplacement(
    context,
    MaterialPageRoute(builder: (context) => LoginScreen()),
  );

  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Center(child: Text('Inscription réussie !')),
      backgroundColor: AppColors.Ter,
    ),
  );
}
// Fonction pour réinitialiser les messages d'erreur
void resetErrorMessages() {
  setState(() {
    errorTextn = "";
    errorTextp ="";
    errorTextmp = "";
    errorTextcp = "";
    errorTexti = "";
    errorTextq = "";
    errorTextirq = "";
    errorTextf = "";
    errorText = "";
  });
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
                  onPressed: () {
                    Navigator.pop(context); // Retour à la page précédente
                  },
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
                labelWithAsterisk('Nom'),
                TextField(
                  controller: firstNameController,
                  decoration: InputDecoration(
                    prefixIcon: Icon(Icons.person, color: colorScheme.primary),
                   // hintText: 'Nom',
                    filled: true,
                    fillColor: Colors.green[50],
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
                SizedBox(height: 3),
                if (errorTextn.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 10.0),
                    child: Text(
                      textAlign: TextAlign.center,
                      errorTextn,
                      style: TextStyle(color: AppColors.Ter),
                    ),
                  ),
                SizedBox(height: 20),
                labelWithAsterisk('Prénom'),
                TextField(
                  controller: lastNameController,
                  decoration: InputDecoration(
                    prefixIcon: Icon(Icons.person, color: colorScheme.primary),
                   // hintText: 'Prénom',
                    filled: true,
                    fillColor: Colors.green[50],
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
                 SizedBox(height: 3),
                if (errorTextp.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 10.0),
                    child: Text(
                      textAlign: TextAlign.center,
                      errorTextp,
                      style: TextStyle(color: AppColors.Ter),
                    ),
                  ),
                SizedBox(height: 20),
                labelWithAsterisk('Mot de passe'),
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
                   // hintText: 'Mot de passe',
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
                 SizedBox(height: 3),
                 if (errorTextmp.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 10.0),
                    child: Text(
                      textAlign: TextAlign.center,
                      errorTextmp,
                      style: TextStyle(color: AppColors.Ter),
                    ),
                  ),
                SizedBox(height: 20),
                labelWithAsterisk('Confirmer mot de passe'),
                TextField(
                  controller: confirmPasswordController,
                  obscureText: !isConfirmPasswordVisible,
                  decoration: InputDecoration(
                    prefixIcon: Icon(Icons.lock, color: colorScheme.primary),
                   // hintText: 'Confirmer mot de passe',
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
                 SizedBox(height: 3),
                if (errorTextcp.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 10.0),
                    child: Text(
                      textAlign: TextAlign.center,
                      errorTextcp,
                      style: TextStyle(color: AppColors.Ter),
                    ),
                  ),
                     if (passwordController.text != confirmPasswordController.text)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 10.0),
                    child: Text(
                      textAlign: TextAlign.center,
                      errorTextmi,
                      style: TextStyle(color: AppColors.Ter),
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
                                color: passwordController.text.contains(
                                        RegExp(r'[!@#$%^&*(),.?":{}|<>]'))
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
                labelWithAsterisk('Indice mot de passe'),
                TextField(
                  controller: hintController,
                  decoration: InputDecoration(
                    prefixIcon: Icon(Icons.help, color: colorScheme.primary),
                   // hintText: 'Indice mot de passe',
                    filled: true,
                    fillColor: Colors.green[50],
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
                 SizedBox(height: 3),
                if (errorTexti.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 10.0),
                    child: Text(
                      textAlign: TextAlign.center,
                      errorTexti,
                      style: TextStyle(color: AppColors.Ter),
                    ),
                  ),
                SizedBox(height: 20),
                labelWithAsterisk('Question de sécurité'),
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
                      // hint: Text(
                      //   'Question de sécurité',
                      //   style: TextStyle(color: Colors.black),
                      // ),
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
                 SizedBox(height: 3),
                if (errorTextq.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 10.0),
                    child: Text(
                      textAlign: TextAlign.center,
                      errorTextq,
                      style: TextStyle(color: AppColors.Ter),
                    ),
                  ),
                SizedBox(height: 20),
                labelWithAsterisk('Réponse à la question'),
                TextField(
                  controller: answerController,
                  decoration: InputDecoration(
                    prefixIcon:
                        Icon(Icons.question_answer, color: colorScheme.primary),
                  //  hintText: 'Réponse à la question',
                    filled: true,
                    fillColor: Colors.green[50],
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
                 SizedBox(height: 3),
                if (errorTextirq.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 10.0),
                    child: Text(
                      textAlign: TextAlign.center,
                      errorTextirq,
                      style: TextStyle(color: AppColors.Ter),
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
                if (agreeToPolicy == false)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 10.0),
                    child: Text(
                      textAlign: TextAlign.center,
                      errorTextpc,
                      style: TextStyle(color: AppColors.Ter),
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
