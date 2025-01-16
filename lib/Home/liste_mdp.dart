// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:generateur_mdp/categoryPass.dart';
import 'package:shared_preferences/shared_preferences.dart';

class PasswordListPage extends StatefulWidget {
  @override
  _PasswordListPageState createState() => _PasswordListPageState();
}

class _PasswordListPageState extends State<PasswordListPage> {
  List<String> mdps = [];

  @override
  void initState() {
    super.initState();
    _loadPasswords();
  }

  // Fonction pour charger les mots de passe enregistrés
  Future<void> _loadPasswords() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      mdps = prefs.getStringList('mdp') ?? [];
    });
      // Debug: Vérification du chargement
  print("Chargement des mots de passe: $mdps");
  }

  // Fonction pour supprimer un mot de passe spécifique
  Future<void> _deletePassword(int index) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      mdps.removeAt(index);
    });
    await prefs.setStringList('mdp', mdps);
  }
    Future<void> _copyToClipboard(String password) async {
    await Clipboard.setData(ClipboardData(text: password));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Mot de passe copié')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Center(child: Text('Liste des mots de passe'))),
      body: mdps.isEmpty
          ? Center(child: Text('Aucun mot de passe enregistré'))
          : ListView.builder(
              itemCount: mdps.length,
              itemBuilder: (context, index) {
                // Récupération du mot de passe et de la date depuis la chaîne
                final passwordData = mdps[index].split(' - ');
                final password = passwordData[0];
                final date = passwordData.length > 1 ? passwordData[1] : '';

                return ListTile(
                  leading: IconButton(onPressed: (){
                    _copyToClipboard(password);
                  }, icon: Icon(Icons.copy, color: colorScheme.primary,)),
                  title: Text(password, style: TextStyle(color: Colors.black),),
                  subtitle: Text('Utilisé le: $date'),
                  trailing: IconButton(
                    icon: Icon(Icons.delete, color: Colors.red),
                    onPressed: () {
                      _deletePassword(index);
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('Mot de passe supprimé')),
                      );
                    },
                  ),
                );
              },
            ),
    );
  }
}
