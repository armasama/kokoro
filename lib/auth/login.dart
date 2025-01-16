// // ignore_for_file: prefer_const_constructors

// import 'package:flutter/material.dart';
// import 'package:generateur_mdp/Home/HomePage.dart';
// import 'package:generateur_mdp/auth/forgotPassword.dart';
// import 'package:generateur_mdp/config/appColors.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:local_auth/local_auth.dart';

// class LoginScreen extends StatefulWidget {
//   @override
//   _LoginScreenState createState() => _LoginScreenState();
// }

// class _LoginScreenState extends State<LoginScreen> {
//   final TextEditingController passwordController = TextEditingController();
//   String? passwordHint;
//   String? errorText;
//   final LocalAuthentication _localAuth = LocalAuthentication();

//   @override
//   void initState() {
//     super.initState();
//     loadPasswordHint();
//   }

//   // Charger l'indice du mot de passe depuis SharedPreferences
//   Future<void> loadPasswordHint() async {
//     SharedPreferences prefs = await SharedPreferences.getInstance();
//     setState(() {
//       passwordHint = prefs.getString('hint');
//     });
//   }

//   // Vérification de la connexion avec le mot de passe
//   Future<void> checkLogin() async {
//     SharedPreferences prefs = await SharedPreferences.getInstance();
//     String? storedPassword = prefs.getString('password');

//     // Si le mot de passe est incorrect
//     if (passwordController.text == storedPassword) {
//       // Connexion réussie
//       Navigator.of(context)
//           .pushReplacement(MaterialPageRoute(builder: (context) => HomePage()));
//     } else {
//       // Erreur de connexion
//       setState(() {
//         errorText = "Mot de passe incorrect.";
//       });
//     }
//   }

//   bool _isPasswordVisible = false;
//   bool _isIndiceVisible = false;
//   // Fonction pour authentification biométrique
//   Future<void> authenticateWithBiometrics() async {
//     bool isAuthenticated = false;

//     try {
//       isAuthenticated = await _localAuth.authenticate(
//         localizedReason:
//             'Utilisez votre empreinte digitale ou reconnaissance faciale pour vous connecter.',
//         options: AuthenticationOptions(
//           stickyAuth:
//               true, // Pour forcer la biométrie jusqu'à ce que l'utilisateur réussisse ou échoue
//         ),
//       );
//     } catch (e) {
//       print('Erreur d\'authentification biométrique: $e');
//     }

//     if (isAuthenticated) {
//       // Connexion réussie avec biométrie
//       Navigator.of(context)
//           .pushReplacement(MaterialPageRoute(builder: (context) => HomePage()));
//     } else {
//       setState(() {
//         errorText = "Échec de l'authentification biométrique.";
//       });
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: colorScheme.primary,
//       body: Center(
//         child: Padding(
//           padding: const EdgeInsets.all(30.0),
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               SizedBox(
//                 height: 30,
//               ),
//               Text(
//                 'Content de vous revoir',
//                 style: TextStyle(
//                     fontSize: 28,
//                     fontWeight: FontWeight.bold,
//                     color: Colors.white),
//               ),
//               SizedBox(height: 10),
//               Text(
//                 'Connectez-vous à votre compte',
//                 style: TextStyle(fontSize: 16, color: Colors.white),
//               ),
//               SizedBox(height: 30),
//               // Champ pour le mot de passe

//               TextField(
//                 controller: passwordController,
//                 obscureText:
//                     !_isPasswordVisible, // Contrôle la visibilité du mot de passe
//                 decoration: InputDecoration(
//                   prefixIcon: Icon(Icons.lock,
//                       color: Theme.of(context).colorScheme.primary),
//                   suffixIcon: GestureDetector(
//                     onTap: () {
//                       setState(() {
//                         _isPasswordVisible = !_isPasswordVisible;
//                       });
//                     },
//                     child: Icon(
//                       _isPasswordVisible
//                           ? Icons.visibility
//                           : Icons.visibility_off,
//                       color: Colors.grey,
//                     ),
//                   ),
//                   hintText: 'Mot de passe',
//                   filled: true,
//                   fillColor: Colors.green[50],
//                   border: OutlineInputBorder(
//                     borderRadius: BorderRadius.circular(10),
//                     borderSide: BorderSide.none,
//                   ),
//                 ),
//               ),
//               SizedBox(height: 10),
//               // Lien pour le mot de passe oublié
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   TextButton(
//                     onPressed: () {
//                       Navigator.of(context).push(
//                         MaterialPageRoute(builder: (_) => ForgotPasswordPage()),
//                       );
//                     },
//                     child: Text(
//                       "Mot de passe oublié ?",
//                       style: TextStyle(color: AppColors.Ter),
//                     ),
//                   ),
//                 ],
//               ),
//               //  SizedBox(height: 10),
//               // Affichage de l'indice du mot de passe, si disponible
//               passwordHint != null
//                   ? Padding(
//                       padding: const EdgeInsets.only(top: 8.0),
//                       child: Column(
//                         children: [
//                           _isIndiceVisible
//                               ? Text(
//                                   "Indice: $passwordHint",
//                                   style: TextStyle(color: AppColors.Secon),
//                                 )
//                               : Container(),
//                           SizedBox(
//                             width: double.infinity,
//                             child: ElevatedButton(
//                               onPressed: () {
//                                 setState(() {
//                                   _isIndiceVisible = true;
//                                 });
//                               },
//                               style: ElevatedButton.styleFrom(
//                                 backgroundColor: AppColors.Ter,
//                                 shape: RoundedRectangleBorder(
//                                   borderRadius: BorderRadius.circular(10),
//                                 ),
//                               ),
//                               child: Text( 
//                                 "Afficher l'indice",
//                                 style: TextStyle(fontSize: 18),
//                               ),
//                             ),
//                           ),
//                         ],
//                       ),
//                     )
//                   : Container(),
//               SizedBox(height: 10),
//               // Affichage de l'erreur si le login échoue
//               errorText != null
//                   ? Text(
//                       errorText!,
//                       style: TextStyle(color: Colors.red),
//                     )
//                   : Container(),
//               SizedBox(height: 20),
//               // Bouton pour se connecter avec le mot de passe
//               SizedBox(
//                 width: double.infinity,
//                 child: ElevatedButton(
//                   onPressed: () {
//                     checkLogin(); // Vérifier la connexion avec le mot de passe
//                   },
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: AppColors.Ter,
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(10),
//                     ),
//                   ),
//                   child: Text(
//                     "Se connecter",
//                     style: TextStyle(fontSize: 18),
//                   ),
//                 ),
//               ),
//               SizedBox(height: 20),
//               // Bouton pour l'authentification biométrique
//               /*  SizedBox(
//                 width: double.infinity,
//                 child: ElevatedButton(
//                   onPressed: authenticateWithBiometrics, // Authentification biométrique
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: AppColors.Ter,
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(10),
//                     ),
//                   ),
//                   child: Text(
//                     "Se connecter avec biométrie",
//                     style: TextStyle(fontSize: 18),
//                   ),
//                 ),
//               ), */
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:generateur_mdp/Home/HomePage.dart' as cs;
import 'package:generateur_mdp/Home/HomePage.dart';
import 'package:generateur_mdp/auth/forgotPassword.dart';
import 'package:generateur_mdp/auth/inscription.dart';
import 'package:generateur_mdp/config/appColors.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:local_auth/local_auth.dart';




class LoginScreen extends StatefulWidget {
  @override
  _LoginScreenState createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController passwordController = TextEditingController();
  String? passwordHint;
  String? errorText;
  final LocalAuthentication _localAuth = LocalAuthentication();

  @override
  void initState() {
    super.initState();
    checkIfLoggedIn();
  }

  Future<void> checkIfLoggedIn() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    bool? isLoggedIn = prefs.getBool('isLoggedIn') ?? false;

    if (!isLoggedIn) {
      Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (context) => RegisterScreen()));
    } else {
      loadPasswordHint();
    }
  }

  Future<void> loadPasswordHint() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      passwordHint = prefs.getString('hint');
    });
  }

  Future<void> checkLogin() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? storedPassword = prefs.getString('password');

    if (passwordController.text == storedPassword) {
      Navigator.of(context)
          .pushReplacement(MaterialPageRoute(builder: (context) => HomePage()));
    } else {
      setState(() {
        errorText = "Mot de passe incorrect.";
      });
    }
  }

  bool _isPasswordVisible = false;
  bool _isIndiceVisible = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:cs.colorScheme.primary,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(30.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Connexion',
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.white),
              ),
              SizedBox(height: 10),
              Text(
                'Content de vous revoir',
                style: TextStyle(fontSize: 16, color: Colors.white),
              ),
              SizedBox(height: 30),
              TextField(
                controller: passwordController,
                obscureText: !_isPasswordVisible,
                decoration: InputDecoration(
                  prefixIcon: Icon(Icons.lock, color: Theme.of(context).colorScheme.primary),
                  suffixIcon: GestureDetector(
                    onTap: () {
                      setState(() {
                        _isPasswordVisible = !_isPasswordVisible;
                      });
                    },
                    child: Icon(
                      _isPasswordVisible ? Icons.visibility : Icons.visibility_off,
                      color: Colors.grey,
                    ),
                  ),
                  hintText: 'Mot de passe',
                  filled: true,
                  fillColor: Colors.green[50],
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
              SizedBox(height: 10),
              TextButton(
                onPressed: () {
                  Navigator.of(context).push(MaterialPageRoute(builder: (_) => ForgotPasswordPage()));
                },
                child: Text("Mot de passe oublié ?", style: TextStyle(color: AppColors.Ter)),
              ),
              passwordHint != null
                  ? Padding(
                      padding: const EdgeInsets.only(top: 8.0),
                      child: Column(
                        children: [
                          _isIndiceVisible
                              ? Text("Indice: $passwordHint", style: TextStyle(color: AppColors.Secon))
                              : Container(),
                          SizedBox(
                          //  width: double.infinity,
                            child: ElevatedButton(
                              onPressed: () {
                                setState(() {
                                  _isIndiceVisible = true;
                                });
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: AppColors.Ter,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10),
                                ),
                              ),
                              child: Text("Afficher l'indice", style: TextStyle(fontSize: 18)),
                            ),
                          ),
                        ],
                      ),
                    )
                  : Container(),
              SizedBox(height: 10),
              errorText != null ? Text(errorText!, style: TextStyle(color: Colors.red)) : Container(),
              SizedBox(height: 10),
              SizedBox( 
              //  width: double.infinity,
                child: ElevatedButton(
                  onPressed: checkLogin,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.Ter,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                 child: Text("Se connecter", style :TextStyle(fontSize: 18))
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
