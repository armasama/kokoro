// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:generateur_mdp/categoryPass.dart';

class AboutApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('À propos de l\'application'),
        centerTitle: true,
        backgroundColor: colorScheme.primary,
      ),
      body: Container(
        color: Colors.lightBlue[50],
        child: SingleChildScrollView(
          padding: EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Image.asset(
                  'assets/k.png',
                  height: 120,
                ),
              ),
              SizedBox(height: 20),
              Center(
                child: Text(
                  'À propos de KôKôRô',
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    color: colorScheme.primary,
                    decoration: TextDecoration.underline,
                  ),
                ),
              ),
              SizedBox(height: 10),
              Text(
                'KôKôRô est une application innovante conçue pour vous aider à générer des mots de passe sécurisés et à comprendre l\'importance de la sécurité en ligne.',
                style: TextStyle(fontSize: 18, color: Colors.black87),
              ),
              SizedBox(height: 20),
              Center(
                child: Text(
                  'Fonctionnalités clés :',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: colorScheme.primary,
                    decoration: TextDecoration.underline,
                  ),
                ),
              ),
              SizedBox(height: 10),
              ..._buildFeatureList(),
              SizedBox(height: 20),
              Center(
                child: Text(
                  'Pourquoi la sécurité des mots de passe est-elle importante ?',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: colorScheme.primary,
                    decoration: TextDecoration.underline,
                  ),
                ),
              ),
              SizedBox(height: 10),
              Text(
                'Les mots de passe sont souvent la première ligne de défense contre le vol de données et d\'identité. Notre application vous aide à créer des mots de passe forts et uniques pour protéger vos informations personnelles.',
                style: TextStyle(fontSize: 18, color: Colors.black87),
              ),
              SizedBox(height: 20),
              Center(
                child: Text(
                  'Contactez-nous',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: colorScheme.primary,
                    decoration: TextDecoration.underline,
                  ),
                ),
              ),
              SizedBox(height: 10),
              Text(
                'Pour toute question ou suggestion, n\'hésitez pas à nous contacter à :',
                style: TextStyle(fontSize: 18, color: Colors.black87),
              ),
              SizedBox(height: 5),
              Text(
                'support@savoirapp.com',
                style: TextStyle(
                  fontSize: 18,
                  color: colorScheme.primary,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  List<Widget> _buildFeatureList() {
    List<String> features = [
      'Générateur de mots de passe sécurisés',
      'Conseils et astuces de sécurité',
      'Quiz interactif sur la cybersécurité',
      'Calculateur de force de mot de passe',
      'Gestionnaire de mots de passe intégré',
    ];

    return features
        .map((feature) => Padding(
              padding: const EdgeInsets.symmetric(vertical: 5.0),
              child: Row(
                children: [
                  Icon(Icons.check_circle, color: colorScheme.primary),
                  SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      feature,
                      style: TextStyle(fontSize: 18, color: Colors.black87),
                    ),
                  ),
                ],
              ),
            ))
        .toList();
  }
}
