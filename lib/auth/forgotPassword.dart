import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:generateur_mdp/auth/login.dart'; // Assurez-vous d'importer la bonne page de login

class ForgotPasswordPage extends StatefulWidget {
  const ForgotPasswordPage({super.key});

  @override
  _ForgotPasswordPageState createState() => _ForgotPasswordPageState();
}

class _ForgotPasswordPageState extends State<ForgotPasswordPage> {
  final _formKey = GlobalKey<FormState>();
  final _answerController = TextEditingController();
  final _newPasswordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  final _hintController = TextEditingController();

  String? _savedAnswer;
  String? _savedQuestion;

  bool _isQuestionCorrect = false;

  @override
  void initState() {
    super.initState();
    _loadSecurityQuestion();
  }

  // Charger la question et la réponse enregistrées
  Future<void> _loadSecurityQuestion() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      _savedQuestion = prefs.getString('securityQuestion');
      _savedAnswer = prefs.getString('securityAnswer');
    });
  }

  // Vérifier la réponse à la question de sécurité
  void _checkAnswer() {
    if (_answerController.text.trim().toLowerCase() ==
        _savedAnswer?.toLowerCase()) {
      setState(() {
        _isQuestionCorrect = true;
      });
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Réponse incorrecte')),
      );
    }
  }

  // Mettre à jour le mot de passe et l'indice
  Future<void> _updatePassword() async {
    print("debut");

    // Validation des champs du formulaire
    if (_formKey.currentState?.validate() ?? false) {
      print("etree");
      // Enregistrez le nouveau mot de passe et l'indice localement
      SharedPreferences prefs = await SharedPreferences.getInstance();
      await prefs.setString('password', _newPasswordController.text);
      await prefs.setString('hint', _hintController.text);

      // Rediriger l'utilisateur vers la page de connexion
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
            builder: (context) => LoginScreen()), // Page de connexion
      );
    } else {
      print("La validation a échoué");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Mot de passe oublié')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text('Question de sécurité',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            SizedBox(height: 20),
            Text(_savedQuestion ?? 'Aucune question de sécurité définie',
                style: TextStyle(fontSize: 16)),
            if (!_isQuestionCorrect) ...[
              SizedBox(height: 20),
              TextFormField(
                controller: _answerController,
                decoration: InputDecoration(labelText: 'Votre réponse'),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Veuillez répondre à la question';
                  }
                  return null;
                },
              ),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: _checkAnswer,
                child: Text('Vérifier la réponse'),
              ),
            ] else ...[
              SizedBox(height: 20),
              Form(
                key: _formKey,
                child: Column(
                  children: [
                    TextFormField(
                      controller: _newPasswordController,
                      obscureText: true,
                      decoration:
                          InputDecoration(labelText: 'Nouveau mot de passe'),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Veuillez entrer un nouveau mot de passe';
                        }
                        return null;
                      },
                    ),
                    SizedBox(height: 20),
                    TextFormField(
                      controller: _confirmPasswordController,
                      obscureText: true,
                      decoration: InputDecoration(
                          labelText: 'Confirmer le mot de passe'),
                      validator: (value) {
                        if (value != _newPasswordController.text) {
                          return 'Les mots de passe ne correspondent pas';
                        }
                        return null;
                      },
                    ),
                    SizedBox(height: 20),
                    TextFormField(
                      controller: _hintController,
                      decoration:
                          InputDecoration(labelText: 'Indice de mot de passe'),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Veuillez entrer un indice';
                        }
                        return null;
                      },
                    ),
                    SizedBox(height: 20),
                    ElevatedButton(
                      onPressed: _updatePassword,
                      child: Text('Mettre à jour le mot de passe'),
                    ),
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
