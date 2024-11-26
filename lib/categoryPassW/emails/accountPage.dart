import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:generateur_mdp/categoryPass.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';

class EmailAccountsPage extends StatefulWidget {
  @override
  _EmailAccountsPageState createState() => _EmailAccountsPageState();
}

class _EmailAccountsPageState extends State<EmailAccountsPage> {
  List<String> emailAccounts = [];

  @override
  void initState() {
    super.initState();
    _loadEmailAccounts();
  }

  Future<void> _loadEmailAccounts() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    List<String> accounts = prefs.getStringList('emails') ?? [];

    // Créez une instance de DateFormat pour le format de date spécifique
    DateFormat dateFormat = DateFormat('dd-MM-yyyy – kk:mm');

    // Trier les comptes par date d'enregistrement (du plus récent au plus ancien)
    accounts.sort((a, b) {
      final dateA =
          a.split(' - ')[3]; // Assurez-vous que la date est à la 4ème position
      final dateB = b.split(' - ')[3];

      // Vérifiez si les dates sont valides
      try {
        final parsedDateA = dateFormat.parse(dateA);
        final parsedDateB = dateFormat.parse(dateB);
        return parsedDateB.compareTo(
            parsedDateA); // Inverser pour du plus récent au plus ancien
      } catch (e) {
        // Si la date n'est pas valide, on ne change pas l'ordre
        return 0;
      }
    });

    setState(() {
      emailAccounts = accounts;
    });

    // Debugging pour vérifier que les données sont bien chargées
    print('Comptes chargés: $emailAccounts');
  }

  Future<void> _deleteEmailAccount(int index) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    emailAccounts.removeAt(index);
    await prefs.setStringList('emails', emailAccounts);
    setState(() {});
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
      appBar: AppBar(
        title: Text('Liste des comptes email'),
      ),
      body: emailAccounts.isEmpty
          ? Center(child: Text('Aucun compte enregistré'))
          : ListView.builder(
              itemCount: emailAccounts.length,
              itemBuilder: (context, index) {
                // Chaque entrée dans 'emailAccounts' est sous forme de chaîne, par exemple :
                // "Gmail - nom_utilisateur - mot_de_passe - date_enregistrement"
                final accountData = emailAccounts[index].split(' - ');
                final title = accountData[0];
                final username = accountData[1];
                final password = accountData[2];
                final date = accountData.length > 3 ? accountData[3] : '';

                return Card(
                  margin: EdgeInsets.symmetric(vertical: 8, horizontal: 16),
                  child: ListTile(
                    title: Text(title),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Nom d’utilisateur : $username'),
                        Text('Date d’enregistrement : $date'),
                      ],
                    ),
                    trailing: PopupMenuButton<String>(
                      onSelected: (value) {
                        if (value == 'Voir le mot de passe') {
                          showDialog(
                            context: context,
                            builder: (context) => AlertDialog(
                              title: Text('Mot de passe'),
                              content: Row(
                                children: [
                                  Text(password),
                                  IconButton(
                                      onPressed: () {
                                        if (password.isNotEmpty) {
                                          _copyToClipboard(password);
                                        }
                                      },
                                      icon: Icon(
                                        Icons.copy,
                                        color: colorScheme.primary,
                                      )),
                                ],
                              ),
                              actions: [
                                TextButton(
                                  onPressed: () => Navigator.pop(context),
                                  child: Text('Fermer'),
                                ),
                              ],
                            ),
                          );
                        } else if (value == 'Supprimer') {
                          _deleteEmailAccount(index);
                        }
                      },
                      itemBuilder: (context) => [
                        PopupMenuItem(
                          value: 'Voir le mot de passe',
                          child: Text('Voir le mot de passe'),
                        ),
                        PopupMenuItem(
                          value: 'Supprimer',
                          child: Text('Supprimer'),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
}
