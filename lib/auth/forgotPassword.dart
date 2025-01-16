// // ignore_for_file: prefer_const_constructors

// import 'package:flutter/material.dart';
// import 'package:generateur_mdp/config/appColors.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:generateur_mdp/auth/login.dart'; // Assurez-vous d'importer la bonne page de login

// class ForgotPasswordPage extends StatefulWidget {
//   const ForgotPasswordPage({super.key});

//   @override
//   _ForgotPasswordPageState createState() => _ForgotPasswordPageState();
// }

// class _ForgotPasswordPageState extends State<ForgotPasswordPage> {
//   final _formKey = GlobalKey<FormState>();
//   final _answerController = TextEditingController();
//   final _newPasswordController = TextEditingController();
//   final _confirmPasswordController = TextEditingController();
//   final _hintController = TextEditingController();

//   String? _savedAnswer;
//   String? _savedQuestion;

//   bool _isQuestionCorrect = false;

//   @override
//   void initState() {
//     super.initState();
//     _loadSecurityQuestion();
//   }

//   // Charger la question et la réponse enregistrées
//   Future<void> _loadSecurityQuestion() async {
//     SharedPreferences prefs = await SharedPreferences.getInstance();
//     setState(() {
//       _savedQuestion = prefs.getString('securityQuestion');
//       _savedAnswer = prefs.getString('securityAnswer');
//     });
//   }

//   // Vérifier la réponse à la question de sécurité
//   void _checkAnswer() {
//     if (_answerController.text.trim().toLowerCase() ==
//         _savedAnswer?.toLowerCase()) {
//       setState(() {
//         _isQuestionCorrect = true;
//       });
//     } else {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text('Réponse incorrecte')),
//       );
//     }
//   }

//   // Mettre à jour le mot de passe et l'indice
//   Future<void> _updatePassword() async {
//     print("debut");

//     // Validation des champs du formulaire
//     if (_formKey.currentState?.validate() ?? false) {
//       print("etree");
//       // Enregistrez le nouveau mot de passe et l'indice localement
//       SharedPreferences prefs = await SharedPreferences.getInstance();
//       await prefs.setString('password', _newPasswordController.text);
//       await prefs.setString('hint', _hintController.text);

//       // Rediriger l'utilisateur vers la page de connexion
//       Navigator.pushReplacement(
//         context,
//         MaterialPageRoute(
//             builder: (context) => LoginScreen()), // Page de connexion
//       );
//     } else {
//       print("La validation a échoué");
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text('Mot de passe oublié')),
//       body: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.stretch,
//           children: [
//             Center(
//               child: Text('Question de sécurité',
//                   style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
//             ),
//             SizedBox(height: 20),
//             Text(_savedQuestion ?? 'Aucune question de sécurité définie',
//                 style: TextStyle(fontSize: 16)),
//             if (!_isQuestionCorrect) ...[
//               SizedBox(height: 20),
//               TextFormField(
//                 controller: _answerController,
//                 decoration: InputDecoration(labelText: 'Votre réponse'),
//                 validator: (value) {
//                   if (value == null || value.isEmpty) {
//                     return 'Veuillez répondre à la question';
//                   }
//                   return null;
//                 },
//               ),
//               SizedBox(height: 20),

//               SizedBox(
//                 child: ElevatedButton(
//                   onPressed: _checkAnswer,
//                   child: Text('Vérifier la réponse', style :TextStyle(fontSize: 18)),
//                    style: ElevatedButton.styleFrom(
//                                   backgroundColor: AppColors.Ter,

//                                 ),
//                 ),
//               ),
//             ] else ...[
//               SizedBox(height: 20),
//               Form(
//                 key: _formKey,
//                 child: Column(
//                   children: [
//                     TextFormField(
//                       controller: _newPasswordController,
//                       obscureText: true,
//                       decoration:
//                           InputDecoration(labelText: 'Nouveau mot de passe'),
//                       validator: (value) {
//                         if (value == null || value.isEmpty) {
//                           return 'Veuillez entrer un nouveau mot de passe';
//                         }
//                         return null;
//                       },
//                     ),
//                     SizedBox(height: 20),
//                     TextFormField(
//                       controller: _confirmPasswordController,
//                       obscureText: true,
//                       decoration: InputDecoration(
//                           labelText: 'Confirmer le mot de passe'),
//                       validator: (value) {
//                         if (value != _newPasswordController.text) {
//                           return 'Les mots de passe ne correspondent pas';
//                         }
//                         return null;
//                       },
//                     ),
//                     SizedBox(height: 20),
//                     TextFormField(
//                       controller: _hintController,
//                       decoration:
//                           InputDecoration(labelText: 'Indice de mot de passe'),
//                       validator: (value) {
//                         if (value == null || value.isEmpty) {
//                           return 'Veuillez entrer un indice';
//                         }
//                         return null;
//                       },
//                     ),
//                     SizedBox(height: 20),
//                     ElevatedButton(
//                       onPressed: _updatePassword,
//                       child: Text('Mettre à jour le mot de passe'),
//                     ),
//                   ],
//                 ),
//               ),
//             ],
//           ],
//         ),
//       ),
//     );
//   }
// }
// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:generateur_mdp/config/appColors.dart';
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
  bool _isPasswordVisible = false;
  String? passwordStrength = '';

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

  // Vérifier la force du mot de passe
  String? _validatePasswordStrength(String? value) {
    if (value == null || value.isEmpty) {
      return 'Veuillez entrer un nouveau mot de passe';
    }
    // Exemple de critères de force de mot de passe
    if (value.length < 8) {
      return 'Le mot de passe doit contenir au moins 8 caractères';
    }
    if (!RegExp(r'[A-Z]').hasMatch(value)) {
      return 'Le mot de passe doit contenir au moins une lettre majuscule';
    }
    if (!RegExp(r'[0-9]').hasMatch(value)) {
      return 'Le mot de passe doit contenir au moins un chiffre';
    }
    if (!RegExp(r'[!@#$%^&*(),.?":{}|<>]').hasMatch(value)) {
      return 'Le mot de passe doit contenir au moins un caractère spécial';
    }
    return null; // Mot de passe valide
  }

  // Mettre à jour le mot de passe et l'indice
  Future<void> _updatePassword() async {
    // Validation des champs du formulaire
    if (_formKey.currentState?.validate() ?? false) {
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
            Center(
              child: Text('Question de sécurité',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            ),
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
              SizedBox(
                child: ElevatedButton(
                  onPressed: _checkAnswer,
                  child: Text('Vérifier la réponse',
                      style: TextStyle(fontSize: 18)),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.Ter,
                  ),
                ),
              ),
            ] else ...[
              SizedBox(height: 20),
              Form(
                key: _formKey,
                child: Column(
                  children: [
                    TextFormField(
                      controller: _newPasswordController,
                      onChanged: (value) {
                        setState(() {
                          passwordStrength = _validatePasswordStrength(value);
                        });
                      },
                      obscureText: !_isPasswordVisible,
                      decoration: InputDecoration(
                        labelText: 'Nouveau mot de passe',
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
                            color: Colors.grey,
                          ),
                        ),
                      ),
                      validator: _validatePasswordStrength,
                    ),
                    SizedBox(height: 20),
                    // Indicateurs de force du mot de passe

                    SizedBox(height: 20),
                    TextFormField(
                      controller: _confirmPasswordController,
                      obscureText: !_isPasswordVisible,
                      decoration: InputDecoration(
                          labelText: 'Confirmer le mot de passe',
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
                              color: Colors.grey,
                            ),
                          )),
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
                    SizedBox(height: 10),
                    blocCriteres(newPasswordController: _newPasswordController),
                    SizedBox(height: 20),
                    ElevatedButton(
                      onPressed: _updatePassword,
                      child: Text('Mettre à jour le mot de passe'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.Ter,
                      ),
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

class blocCriteres extends StatelessWidget {
  const blocCriteres({
    super.key,
    required TextEditingController newPasswordController,
  }) : _newPasswordController = newPasswordController;

  final TextEditingController _newPasswordController;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Critères du mot de passe :',
              style:
                  TextStyle(fontWeight: FontWeight.bold, color: Colors.black),
            ),
            Row(
              children: [
                Icon(Icons.check,
                    color: _newPasswordController.text.length >= 8
                        ? Colors.green
                        : Colors.red),
                SizedBox(width: 5),
                Text(
                  'Au moins 8 caractères',
                  style: TextStyle(color: Colors.black),
                ),
              ],
            ),
            Row(
              children: [
                Icon(Icons.check,
                    color:
                        _newPasswordController.text.contains(RegExp(r'[A-Z]'))
                            ? Colors.green
                            : Colors.red),
                SizedBox(width: 5),
                Text('Au moins une majuscule',
                    style: TextStyle(color: Colors.black)),
              ],
            ),
            Row(
              children: [
                Icon(Icons.check,
                    color:
                        _newPasswordController.text.contains(RegExp(r'[a-z]'))
                            ? Colors.green
                            : Colors.red),
                SizedBox(width: 5),
                Text('Au moins une minuscule',
                    style: TextStyle(color: Colors.black)),
              ],
            ),
            Row(
              children: [
                Icon(Icons.check,
                    color:
                        _newPasswordController.text.contains(RegExp(r'[0-9]'))
                            ? Colors.green
                            : Colors.red),
                SizedBox(width: 5),
                Text('Au moins un chiffre',
                    style: TextStyle(color: Colors.black)),
              ],
            ),
            Row(
              children: [
                Icon(Icons.check,
                    color: _newPasswordController.text
                            .contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]'))
                        ? Colors.green
                        : Colors.red),
                SizedBox(width: 5),
                Text('Au moins un caractère spécial',
                    style: TextStyle(color: Colors.black)),
              ],
            ),
          ],
        ),
      ],
    );
  }
}
