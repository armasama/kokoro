import 'package:flutter/material.dart';
import 'package:generateur_mdp/auth/login.dart';
import 'package:generateur_mdp/config/appColors.dart';
import 'package:shared_preferences/shared_preferences.dart';

final colorScheme = ColorScheme.fromSeed(seedColor: Color(0xFF007BFF));

class RegisterScreen extends StatefulWidget {
  @override
  _RegisterScreenState createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController = TextEditingController();
  final TextEditingController firstNameController = TextEditingController();
  final TextEditingController lastNameController = TextEditingController();
  final TextEditingController hintController = TextEditingController();
  final TextEditingController answerController = TextEditingController();
  
  String? selectedQuestion;
  bool agreeToPolicy = false;
  String errorText = '';

  // Liste des questions de sécurité
  List<String> questions = [
    'Quel est votre animal préféré ?',
    'Quelle est votre couleur préférée ?',
    'Quel est le nom de votre première école ?',
    'Quel est le nom de votre meilleur ami d\'enfance ?',
    'Quel est le nom de votre premier amour ?',
  ];

  Future<void> saveUserData() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString('name', firstNameController.text);
    await prefs.setString('password', passwordController.text);
    await prefs.setString('hint', hintController.text);
    await prefs.setString('securityQuestion', selectedQuestion!);
    await prefs.setString('securityAnswer', answerController.text);
  }

  void register() async {
    if (passwordController.text != confirmPasswordController.text) {
      setState(() {
        errorText = "Les mots de passe ne sont pas identiques.";
      });
    } else if (!agreeToPolicy) {
      setState(() {
        errorText = "Vous devez accepter la politique de confidentialité.";
      });
    } else if (selectedQuestion == null) {
      setState(() {
        errorText = "Veuillez sélectionner une question de sécurité.";
      });
    } else if (answerController.text.isEmpty) {
      setState(() {
        errorText = "Veuillez répondre à la question de sécurité.";
      });
    } else {
      setState(() {
        errorText = '';
      });
      // Enregistrer l'utilisateur dans SharedPreferences
      await saveUserData();

      // Marquer que l'utilisateur est connecté
      SharedPreferences prefs = await SharedPreferences.getInstance();
      await prefs.setBool('isLoggedIn', true);

      // Naviguer vers la page de connexion (LoginScreen)
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (context) => LoginScreen()),
      );
    }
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
                  icon: Icon(Icons.arrow_back, color: AppColors.Ter),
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
                  obscureText: true,
                  decoration: InputDecoration(
                    prefixIcon: Icon(Icons.lock, color: colorScheme.primary),
                    hintText: 'Mot de passe',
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
                  controller: confirmPasswordController,
                  obscureText: true,
                  decoration: InputDecoration(
                    prefixIcon: Icon(Icons.lock, color: colorScheme.primary),
                    hintText: 'Confirmer mot de passe',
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
    borderRadius: BorderRadius.circular(10), // Contour arrondi
    border: Border.all(color: Colors.transparent), // Aucun bord visible
  ),
  width: double.infinity, // Ajuste la largeur du container
  child: Padding(
    padding: const EdgeInsets.symmetric(horizontal: 12.0), // Ajoute un peu d'espace intérieur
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
      isExpanded: true, // S'assure que le Dropdown occupe tout l'espace
      items: questions.map<DropdownMenuItem<String>>((String value) {
        return DropdownMenuItem<String>(
          value: value,
          child: Text(value),
        );
      }).toList(),
      icon: Icon(
        Icons.arrow_drop_down, // Icône personnalisée (flèche)
        color: Colors.black, // Couleur de l'icône
        size: 34, // Taille de l'icône
      ),
      underline: SizedBox(), // Supprime la ligne par défaut
    ),
  ),
),

                SizedBox(height: 20),
                TextField(
                  controller: answerController,
                  decoration: InputDecoration(
                    prefixIcon: Icon(Icons.question_answer, color: colorScheme.primary),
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
                    ),
                    Expanded(
                      child: Text(
                        "J'accepte la politique de confidentialité",
                        style: TextStyle(color: AppColors.Secon),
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
