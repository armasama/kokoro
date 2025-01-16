// ignore_for_file: prefer_const_constructors

/* import 'package:flutter/material.dart';
import 'package:generateur_mdp/model/quizModel.dart';

class QuizPage extends StatefulWidget {
  @override
  _QuizPageState createState() => _QuizPageState();
}

final List<QuestionQuiz> questions = [
  // Cybersécurité
  QuestionQuiz(
    question: "Quel est le mot de passe le plus sécurisé parmi ceux-ci ?",
    options: ["123456", "password", "Qwer!@123", "abc123"],
    correctAnswerIndex: 2,
  ),
  // Protection des données
  QuestionQuiz(
    question: "Quel type de connexion est le plus sûr pour naviguer sur le web ?",
    options: ["HTTP", "FTP", "HTTPS", "Telnet"],
    correctAnswerIndex: 2,
  ),
  // Connaissances générales sur l'Afrique
  QuestionQuiz(
    question: "Quel pays est surnommé 'Le géant de l'Afrique' ?",
    options: ["Nigeria", "Kenya", "Afrique du Sud", "Égypte"],
    correctAnswerIndex: 0,
  ),
  // Mini-jeu 'Trouve le mot de passe'
  QuestionQuiz(
    question: "Quel mot de passe serait le plus difficile à deviner ?",
    options: ["monnom", "motdepasse", "P@ssw0rd!", "1234"],
    correctAnswerIndex: 2,
  ),
  // Cybersécurité
  QuestionQuiz(
    question: "Quel type de logiciel est conçu pour nuire à un ordinateur ?",
    options: ["Antivirus", "Malware", "Pare-feu", "Navigateurs"],
    correctAnswerIndex: 1,
  ),
  QuestionQuiz(
    question: "Qu'est-ce qu'une attaque par 'brute force' ?",
    options: ["Une tentative de phishing", "Une méthode de piratage essayant toutes les combinaisons possibles", "Un vol de données", "Un logiciel malveillant"],
    correctAnswerIndex: 1,
  ),
  QuestionQuiz(
    question: "Quel est l'objectif principal d'un pare-feu ?",
    options: ["Bloquer les virus", "Protéger le réseau en filtrant le trafic entrant et sortant", "Sauvegarder des données", "Détecter les attaques internes"],
    correctAnswerIndex: 1,
  ),
  QuestionQuiz(
    question: "Quel type de virus se propage en se cachant dans d'autres fichiers exécutables ?",
    options: ["Cheval de Troie", "Ver", "Rootkit", "Macro-virus"],
    correctAnswerIndex: 0,
  ),
  QuestionQuiz(
    question: "Quelle pratique est recommandée pour prévenir les attaques de phishing ?",
    options: ["Cliquer sur tous les liens dans les e-mails", "Ignorer les e-mails inconnus", "Vérifier l'adresse de l'expéditeur", "Partager ses informations personnelles en ligne"],
    correctAnswerIndex: 2,
  ),

  // Protection des données
  QuestionQuiz(
    question: "Qu'est-ce qu'un 'cookie' en matière de sécurité en ligne ?",
    options: ["Un logiciel malveillant", "Un fichier stocké pour mémoriser les informations des utilisateurs", "Un protocole de sécurité", "Une connexion sécurisée"],
    correctAnswerIndex: 1,
  ),
  QuestionQuiz(
    question: "Quelle est la meilleure façon de protéger ses informations de carte bancaire en ligne ?",
    options: ["Enregistrer ses données dans le navigateur", "Utiliser une connexion HTTPS", "Utiliser un réseau Wi-Fi public", "Ne pas vérifier la sécurité du site"],
    correctAnswerIndex: 1,
  ),
  QuestionQuiz(
    question: "Qu'est-ce qu'une attaque 'man-in-the-middle' ?",
    options: ["Une attaque où l'attaquant se place entre deux parties pour intercepter les données", "Une tentative d'hameçonnage", "Une attaque de déni de service", "Un vol de mot de passe"],
    correctAnswerIndex: 0,
  ),
  QuestionQuiz(
    question: "Pourquoi est-il important de déconnecter ses sessions sur des ordinateurs publics ?",
    options: ["Pour économiser la batterie", "Pour libérer de l'espace de stockage", "Pour empêcher d'autres personnes d'accéder à vos informations", "Pour désactiver les cookies"],
    correctAnswerIndex: 2,
  ),
  QuestionQuiz(
    question: "Quel est le but des questions de sécurité dans un compte en ligne ?",
    options: ["Ajouter des informations personnelles", "Faciliter l'accès aux hackers", "Aider à récupérer l'accès en cas de mot de passe oublié", "Augmenter les publicités ciblées"],
    correctAnswerIndex: 2,
  ),

  // Bonnes pratiques pour les mots de passe
  QuestionQuiz(
    question: "Pourquoi est-il déconseillé d'utiliser le même mot de passe partout ?",
    options: ["Pour éviter de l'oublier", "Pour réduire le risque de vol de toutes vos informations en cas de piratage", "Parce que c'est compliqué", "Parce que ce n'est pas sécurisé"],
    correctAnswerIndex: 1,
  ),
  QuestionQuiz(
    question: "Qu'est-ce qu'un gestionnaire de mots de passe ?",
    options: ["Un logiciel pour sauvegarder tous ses mots de passe de manière sécurisée", "Un outil pour hacker les mots de passe", "Un système pour créer des mots de passe", "Une extension de navigateur"],
    correctAnswerIndex: 0,
  ),
  QuestionQuiz(
    question: "Combien de caractères au minimum un mot de passe devrait-il avoir pour être sécurisé ?",
    options: ["4", "6", "8", "12"],
    correctAnswerIndex: 3,
  ),
  QuestionQuiz(
    question: "Quel est un bon exemple de mot de passe sécurisé ?",
    options: ["12345678", "password", "Secur@1234", "abc123"],
    correctAnswerIndex: 2,
  ),
  QuestionQuiz(
    question: "Quelle est une bonne pratique pour créer un mot de passe ?",
    options: ["Utiliser uniquement des lettres", "Inclure des chiffres et des caractères spéciaux", "Utiliser son nom", "Utiliser des mots communs"],
    correctAnswerIndex: 1,
  ),

  // Protection de la vie privée en ligne
  QuestionQuiz(
    question: "Quel réseau est sécurisé pour naviguer sur le web ?",
    options: ["HTTP", "HTTPS", "FTP", "POP3"],
    correctAnswerIndex: 1,
  ),
  QuestionQuiz(
    question: "Quel est l'objectif principal d'un certificat SSL sur un site web ?",
    options: ["Accélérer le site", "Sécuriser la connexion entre l'utilisateur et le site", "Afficher des publicités", "Améliorer le SEO"],
    correctAnswerIndex: 1,
  ),
  QuestionQuiz(
    question: "Que signifie 'authentification à deux facteurs' ?",
    options: ["Utiliser deux mots de passe", "Vérifier l'identité avec deux éléments différents", "Utiliser deux comptes", "Naviguer sur deux sites en même temps"],
    correctAnswerIndex: 1,
  ),
  QuestionQuiz(
    question: "Quelle est la meilleure façon de sécuriser son compte e-mail ?",
    options: ["Utiliser un mot de passe fort et l'authentification à deux facteurs", "Changer d'adresse e-mail régulièrement", "Ignorer les mises à jour de sécurité", "Partager son mot de passe avec des amis"],
    correctAnswerIndex: 0,
  ),
  QuestionQuiz(
    question: "Qu'est-ce que l'anonymisation des données ?",
    options: ["Effacer toutes les données personnelles", "Transformer les données pour qu'elles ne soient plus traçables à une personne", "Partager les données publiquement", "Envoyer les données aux gouvernements"],
    correctAnswerIndex: 1,
  ),
];


class _QuizPageState extends State<QuizPage> {
  int currentQuestionIndex = 0;
  int score = 0;

  void checkAnswer(int selectedIndex) {
    if (selectedIndex == questions[currentQuestionIndex].correctAnswerIndex) {
      setState(() {
        score++;
      });
    }

    if (currentQuestionIndex < questions.length - 1) {
      setState(() {
        currentQuestionIndex++;
      });
    } else {
      showDialog(
        context: context,
        builder: (ctx) => AlertDialog(
          title: Text("Quiz Terminé!"),
          content: Text("Votre score est : $score/${questions.length}"),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(ctx).pop();
                setState(() {
                  currentQuestionIndex = 0;
                  score = 0;
                });
              },
              child: Text("Recommencer"),
            ),
          ],
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Quiz")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Question ${currentQuestionIndex + 1}/${questions.length}",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 20),
            Text(
              questions[currentQuestionIndex].question,
              style: TextStyle(fontSize: 18),
            ),
            SizedBox(height: 20),
            Column(
              children: List.generate(
                questions[currentQuestionIndex].options.length,
                (index) => ElevatedButton(
                  onPressed: () => checkAnswer(index),
                  child: Text(questions[currentQuestionIndex].options[index]),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
 */

import 'package:flutter/material.dart';
import 'package:generateur_mdp/config/appColors.dart';
import 'package:generateur_mdp/model/quizModel.dart';

class QuizPage extends StatefulWidget {
  @override
  _QuizPageState createState() => _QuizPageState();
}
final colorScheme = ColorScheme.fromSeed(seedColor: Color(0xFF007BFF));

final List<QuestionQuiz> questions = [
  // Vos questions ici (comme dans le code fourni)
  QuestionQuiz(
    question: "Quel est le mot de passe le plus sécurisé parmi ceux-ci ?",
    options: ["123456", "password", "Qwer!@123", "abc123"],
    correctAnswerIndex: 2,
  ),
  // Protection des données
  QuestionQuiz(
    question: "Quel type de connexion est le plus sûr pour naviguer sur le web ?",
    options: ["HTTP", "FTP", "HTTPS", "Telnet"],
    correctAnswerIndex: 2,
  ),
  // Mini-jeu 'Trouve le mot de passe'
  QuestionQuiz(
    question: "Quel mot de passe serait le plus difficile à deviner ?",
    options: ["monnom", "motdepasse", "P@ssw0rd!", "1234"],
    correctAnswerIndex: 2,
  ),
  // Cybersécurité
  QuestionQuiz(
    question: "Quel type de logiciel est conçu pour nuire à un ordinateur ?",
    options: ["Antivirus", "Malware", "Pare-feu", "Navigateurs"],
    correctAnswerIndex: 1,
  ),
  QuestionQuiz(
    question: "Qu'est-ce qu'une attaque par 'brute force' ?",
    options: ["Une tentative de phishing", "Une méthode de piratage essayant toutes les combinaisons possibles", "Un vol de données", "Un logiciel malveillant"],
    correctAnswerIndex: 1,
  ),
  QuestionQuiz(
    question: "Quel est l'objectif principal d'un pare-feu ?",
    options: ["Bloquer les virus", "Protéger le réseau en filtrant le trafic entrant et sortant", "Sauvegarder des données", "Détecter les attaques internes"],
    correctAnswerIndex: 1,
  ),
  QuestionQuiz(
    question: "Quel type de virus se propage en se cachant dans d'autres fichiers exécutables ?",
    options: ["Cheval de Troie", "Ver", "Rootkit", "Macro-virus"],
    correctAnswerIndex: 0,
  ),
  QuestionQuiz(
    question: "Quelle pratique est recommandée pour prévenir les attaques de phishing ?",
    options: ["Cliquer sur tous les liens dans les e-mails", "Ignorer les e-mails inconnus", "Vérifier l'adresse de l'expéditeur", "Partager ses informations personnelles en ligne"],
    correctAnswerIndex: 2,
  ),

  // Protection des données
  QuestionQuiz(
    question: "Qu'est-ce qu'un 'cookie' en matière de sécurité en ligne ?",
    options: ["Un logiciel malveillant", "Un fichier stocké pour mémoriser les informations des utilisateurs", "Un protocole de sécurité", "Une connexion sécurisée"],
    correctAnswerIndex: 1,
  ),
  QuestionQuiz(
    question: "Quelle est la meilleure façon de protéger ses informations de carte bancaire en ligne ?",
    options: ["Enregistrer ses données dans le navigateur", "Utiliser une connexion HTTPS", "Utiliser un réseau Wi-Fi public", "Ne pas vérifier la sécurité du site"],
    correctAnswerIndex: 1,
  ),
  QuestionQuiz(
    question: "Qu'est-ce qu'une attaque 'man-in-the-middle' ?",
    options: ["Une attaque où l'attaquant se place entre deux parties pour intercepter les données", "Une tentative d'hameçonnage", "Une attaque de déni de service", "Un vol de mot de passe"],
    correctAnswerIndex: 0,
  ),
  QuestionQuiz(
    question: "Pourquoi est-il important de déconnecter ses sessions sur des ordinateurs publics ?",
    options: ["Pour économiser la batterie", "Pour libérer de l'espace de stockage", "Pour empêcher d'autres personnes d'accéder à vos informations", "Pour désactiver les cookies"],
    correctAnswerIndex: 2,
  ),
  QuestionQuiz(
    question: "Quel est le but des questions de sécurité dans un compte en ligne ?",
    options: ["Ajouter des informations personnelles", "Faciliter l'accès aux hackers", "Aider à récupérer l'accès en cas de mot de passe oublié", "Augmenter les publicités ciblées"],
    correctAnswerIndex: 2,
  ),

  // Bonnes pratiques pour les mots de passe
  QuestionQuiz(
    question: "Pourquoi est-il déconseillé d'utiliser le même mot de passe partout ?",
    options: ["Pour éviter de l'oublier", "Pour réduire le risque de vol de toutes vos informations en cas de piratage", "Parce que c'est compliqué", "Parce que ce n'est pas sécurisé"],
    correctAnswerIndex: 1,
  ),
  QuestionQuiz(
    question: "Qu'est-ce qu'un gestionnaire de mots de passe ?",
    options: ["Un logiciel pour sauvegarder tous ses mots de passe de manière sécurisée", "Un outil pour hacker les mots de passe", "Un système pour créer des mots de passe", "Une extension de navigateur"],
    correctAnswerIndex: 0,
  ),
  QuestionQuiz(
    question: "Combien de caractères au minimum un mot de passe devrait-il avoir pour être sécurisé ?",
    options: ["4", "6", "8", "12"],
    correctAnswerIndex: 3,
  ),
  QuestionQuiz(
    question: "Quel est un bon exemple de mot de passe sécurisé ?",
    options: ["12345678", "password", "Secur@1234", "abc123"],
    correctAnswerIndex: 2,
  ),
  QuestionQuiz(
    question: "Quelle est une bonne pratique pour créer un mot de passe ?",
    options: ["Utiliser uniquement des lettres", "Inclure des chiffres et des caractères spéciaux", "Utiliser son nom", "Utiliser des mots communs"],
    correctAnswerIndex: 1,
  ),

  // Protection de la vie privée en ligne
  QuestionQuiz(
    question: "Quel réseau est sécurisé pour naviguer sur le web ?",
    options: ["HTTP", "HTTPS", "FTP", "POP3"],
    correctAnswerIndex: 1,
  ),
  QuestionQuiz(
    question: "Quel est l'objectif principal d'un certificat SSL sur un site web ?",
    options: ["Accélérer le site", "Sécuriser la connexion entre l'utilisateur et le site", "Afficher des publicités", "Améliorer le SEO"],
    correctAnswerIndex: 1,
  ),
  QuestionQuiz(
    question: "Que signifie 'authentification à deux facteurs' ?",
    options: ["Utiliser deux mots de passe", "Vérifier l'identité avec deux éléments différents", "Utiliser deux comptes", "Naviguer sur deux sites en même temps"],
    correctAnswerIndex: 1,
  ),
  QuestionQuiz(
    question: "Quelle est la meilleure façon de sécuriser son compte e-mail ?",
    options: ["Utiliser un mot de passe fort et l'authentification à deux facteurs", "Changer d'adresse e-mail régulièrement", "Ignorer les mises à jour de sécurité", "Partager son mot de passe avec des amis"],
    correctAnswerIndex: 0,
  ),
  QuestionQuiz(
    question: "Qu'est-ce que l'anonymisation des données ?",
    options: ["Effacer toutes les données personnelles", "Transformer les données pour qu'elles ne soient plus traçables à une personne", "Partager les données publiquement", "Envoyer les données aux gouvernements"],
    correctAnswerIndex: 1,
  ),
  // Ajoutez les autres questions ici...
];


class _QuizPageState extends State<QuizPage> {
  int currentQuestionIndex = 0;
  int scoreCorrect = 0;
  int scoreIncorrect = 0;
  bool answered = false;
  int? selectedOption;
  List<QuestionQuiz> shuffledQuestions = [];

  @override
  void initState() {
    super.initState();
    shuffleQuestions(); // Mélange les questions au début
  }

  void shuffleQuestions() {
    shuffledQuestions = List.from(questions)..shuffle(); // Crée une copie mélangée des questions
  }

  void checkAnswer(int index) {
    setState(() {
      answered = true;
      selectedOption = index;
      if (index == shuffledQuestions[currentQuestionIndex].correctAnswerIndex) {
        scoreCorrect++;
      } else {
        scoreIncorrect++;
      }
    });
  }

  void nextQuestion() {
    setState(() {
      answered = false;
      selectedOption = null;
      if (currentQuestionIndex < shuffledQuestions.length - 1) {
        currentQuestionIndex++;
      } else {
        // Quiz terminé, affichez le score final
        showDialog(
          context: context,
          builder: (context) => AlertDialog(
            backgroundColor: colorScheme.primary,
            title: Text(
              "Quiz Terminé!",
              style: TextStyle(color: AppColors.Secon),
            ),
            content: Text(
              "Bonnes réponses : $scoreCorrect\nMauvaises réponses : $scoreIncorrect",
              style: TextStyle(color: AppColors.Secon),
            ),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.of(context).pop();
                  resetQuiz();
                },
                child: Text(
                  "Recommencer",
                  style: TextStyle(color: AppColors.Secon),
                ),
              ),
            ],
          ),
        );
      }
    });
  }

  void resetQuiz() {
    setState(() {
      currentQuestionIndex = 0;
      scoreCorrect = 0;
      scoreIncorrect = 0;
      answered = false;
      selectedOption = null;
      shuffleQuestions(); // Mélange les questions lors du reset
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Quiz")),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(child: Image.asset("assets/quiz.png", height: 200)),
              Center(
                child: Text(
                  "Question ${currentQuestionIndex + 1}/${shuffledQuestions.length}",
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
              ),
              SizedBox(height: 20),
              Center(
                child: Text(
                  shuffledQuestions[currentQuestionIndex].question,
                  style: TextStyle(fontSize: 18),
                  textAlign: TextAlign.center,
                ),
              ),
              SizedBox(height: 20),
              Column(
                children: List.generate(
                  shuffledQuestions[currentQuestionIndex].options.length,
                  (index) => GestureDetector(
                    onTap: answered ? null : () => checkAnswer(index),
                    child: Container(
                      width: double.infinity,
                      padding: EdgeInsets.symmetric(vertical: 12),
                      margin: EdgeInsets.symmetric(vertical: 5),
                      decoration: BoxDecoration(
                        color: answered
                            ? (index == shuffledQuestions[currentQuestionIndex].correctAnswerIndex
                                ? Colors.green
                                : (index == selectedOption ? Colors.red : AppColors.Ter))
                            : colorScheme.primary,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Center(
                        child: Text(
                          shuffledQuestions[currentQuestionIndex].options[index],
                          textAlign: TextAlign.center,
                          style: TextStyle(color: Colors.white, fontSize: 16),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              if (answered)
                Center(
                  child: Padding(
                    padding: const EdgeInsets.only(top: 20),
                    child: ElevatedButton(
                      onPressed: nextQuestion,
                      child: Text("Suivant", style:TextStyle(
                        fontSize:18,
                      )),
                      
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}










// class _QuizPageState extends State<QuizPage> {
//   int currentQuestionIndex = 0;
//   int scoreCorrect = 0;
//   int scoreIncorrect = 0;
//   bool answered = false;
//   int? selectedOption;

//   void checkAnswer(int index) {
//     setState(() {
//       answered = true;
//       selectedOption = index;
//       if (index == questions[currentQuestionIndex].correctAnswerIndex) {
//         scoreCorrect++;
//       } else {
//         scoreIncorrect++;
//       }
//     });
//   }

//   void nextQuestion() {
//     setState(() {
//       answered = false;
//       selectedOption = null;
//       if (currentQuestionIndex < questions.length - 1) {
//         currentQuestionIndex++;
//       } else {
//         // Quiz terminé, affichez le score final
//         showDialog(
//           context: context,
//           builder: (context) => AlertDialog(
//             backgroundColor: colorScheme.primary,
//             title: Text("Quiz Terminé!", style: TextStyle(color: AppColors.Secon),),
//             content: Text("Bonnes réponses : $scoreCorrect\nMauvaises réponses : $scoreIncorrect",  style: TextStyle(color: AppColors.Secon),),
//             actions: [
//               TextButton(
//                 onPressed: () {
//                   Navigator.of(context).pop();
//                   resetQuiz();
//                 },
//                 child: Text("Recommencer" , style: TextStyle(color: AppColors.Secon),),
//               ),
//             ],
//           ),
//         );
//       }
//     });
//   }

//   void resetQuiz() {
//     setState(() {
//       currentQuestionIndex = 0;
//       scoreCorrect = 0;
//       scoreIncorrect = 0;
//       answered = false;
//       selectedOption = null;
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text("Quiz")),
//       body: SingleChildScrollView(
//         child: Padding(
//           padding: const EdgeInsets.all(16.0),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Center(child: Image.asset("assets/quiz.png", height: 200,)),
//               Text(
//                 "Question ${currentQuestionIndex + 1}/${questions.length}",
//                 style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
//               ),
//               SizedBox(height: 20),
//               Text(
//                 questions[currentQuestionIndex].question,
//                 style: TextStyle(fontSize: 18),
//                 textAlign: TextAlign.center,
//               ),
//               SizedBox(height: 20),
//               Column(
//                 children: List.generate(
//                   questions[currentQuestionIndex].options.length,
//                   (index) => GestureDetector(
//                     onTap: answered ? null : () => checkAnswer(index),
//                     child: Container(
//                       width: double.infinity,
//                       padding: EdgeInsets.symmetric(vertical: 12),
//                       margin: EdgeInsets.symmetric(vertical: 5),
//                       decoration: BoxDecoration(
//                         color: answered
//                             ? (index == questions[currentQuestionIndex].correctAnswerIndex
//                                 ? Colors.green
//                                 : (index == selectedOption ? Colors.red : AppColors.Ter))
//                             : colorScheme.primary,
//                         borderRadius: BorderRadius.circular(8),
//                       ),
//                       child: Center(
//                         child: Text(
//                           questions[currentQuestionIndex].options[index],
//                           textAlign: TextAlign.center,
//                           style: TextStyle(color: Colors.white, fontSize: 16),
//                         ),
//                       ),
//                     ),
//                   ),
//                 ),
//               ),
//               if (answered)
//                 Center(
//                   child: Padding(
//                     padding: const EdgeInsets.only(top: 20),
//                     child: ElevatedButton(
//                       onPressed: nextQuestion,
//                       child: Text("Suivant"),
//                     ),
//                   ),
//                 ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
