// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:generateur_mdp/config/appColors.dart';

class SecurityTipCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // Liste des astuces de sécurité
    List<String> securityTips = [
  "Utilise un gestionnaire de mots de passe pour garder tes informations en sécurité.",
  "Active l'authentification à deux facteurs pour plus de sécurité.",
  "Ne clique pas sur des liens suspects dans tes e-mails.",
  "Mets à jour tes mots de passe régulièrement pour protéger tes comptes.",
  "Vérifie les paramètres de confidentialité sur les réseaux sociaux.",
  "Fais attention aux réseaux Wi-Fi publics et utilise un VPN.",
  "Change tes mots de passe si tu penses qu'ils ont été compromis.",
  "Rends-toi régulièrement sur le site 'Have I Been Pwned?' pour vérifier si ton adresse email a été impliquée dans une violation de données.",
  "Utilise des mots de passe longs et complexes pour chaque service.",
  "Sois vigilant face aux tentatives de phishing et de scams.",
  "Évite de partager des informations sensibles par message ou email.",
  "Vérifie l'URL avant de te connecter : assure-toi qu'elle commence par 'https://' pour éviter les sites de phishing.",
  "Ne jamais réutiliser les mots de passe sur plusieurs sites. Utilise un gestionnaire de mots de passe pour les garder uniques.",
  "Installe un logiciel antivirus sur tous tes appareils pour te protéger contre les malwares.",
  "Évite de sauvegarder tes mots de passe dans les navigateurs, privilégie un gestionnaire de mots de passe sécurisé.",
  "Choisis des questions de sécurité difficiles à deviner, en évitant des réponses évidentes comme le nom de ton animal.",
  "Ne donne pas d'accès à tes comptes à des applications tierces non vérifiées, cela peut compromettre ta sécurité.",
  "Ferme toujours tes sessions quand tu as fini, surtout sur des appareils publics ou partagés.",
  "Sois prudent lorsque tu partages des informations par téléphone. Les entreprises légitimes ne demandent pas ces informations par appel.",
  "Méfie-toi des offres trop belles pour être vraies, elles sont souvent utilisées pour des arnaques.",
  "Évite d'utiliser des mots de passe évidents comme '123456' ou 'password'. Utilise des combinaisons alphanumériques.",
  "Surveille tes comptes bancaires et cartes de crédit pour détecter toute activité suspecte rapidement.",
  "Installe des mises à jour de sécurité dès qu'elles sont disponibles pour tes appareils et logiciels.",
  "Utilise un réseau privé virtuel (VPN) lorsque tu te connectes à des réseaux Wi-Fi publics ou non sécurisés.",
  "Ne partage jamais tes mots de passe par email, message texte ou téléphone, même avec des amis ou de la famille.",
  "Active les notifications de sécurité pour tes comptes en ligne, afin d'être informé des connexions suspectes.",
  "Utilise un mot de passe différent pour chaque compte important afin d'éviter qu'un piratage n'expose tous tes services.",
  "Fais régulièrement une vérification de ton historique de connexions sur tes comptes importants pour repérer toute activité suspecte.",
  "Ne télécharge des applications que depuis des sources fiables, comme l'App Store ou le Google Play Store.",
  "N'accepte pas les demandes d'ajout d'amis de personnes que tu ne connais pas sur les réseaux sociaux.",
  "Active la vérification en deux étapes pour tes e-mails, car c'est souvent le point d'entrée pour des attaques ciblées.",
  "Efface les cookies et l'historique de ton navigateur régulièrement pour éviter que tes informations personnelles ne soient collectées.",
  "Méfie-toi des publicités suspectes qui peuvent contenir des malwares ou des liens vers des sites de phishing.",
  "Active un mot de passe ou une méthode de verrouillage sur ton téléphone pour le protéger contre les accès non autorisés.",
  "Évite d'utiliser ton compte principal pour des inscriptions à des sites peu fiables. Utilise une adresse email secondaire pour cela.",
  "Sécurise ta connexion à Internet en utilisant un routeur qui prend en charge les dernières normes de sécurité (comme WPA3)."
];


    // Récupérer l'index du jour (par exemple, le 7 du mois donnera l'index 7)
    int dayIndex = DateTime.now().day % securityTips.length;

    // Sélectionner l'astuce du jour
    String dailyTip = securityTips[dayIndex];

    return Card(
      color: AppColors.Ter,
      margin: EdgeInsets.only(bottom: 16),
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            Center(
              child: Text(
                '« $dailyTip » ',
                style: TextStyle(fontSize: 14, ),
              ),
            ),
             Text(
              '– Astuce de sécurité du jour -',
              style: TextStyle(fontSize: 18, fontStyle: FontStyle.italic, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}
