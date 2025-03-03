import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:generateur_mdp/auth/login.dart';
import 'package:generateur_mdp/categoryPass.dart';
import 'package:generateur_mdp/main.dart';
import 'package:generateur_mdp/model/inactive.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';

class EmailAccountsPage extends StatefulWidget {
  @override
  _EmailAccountsPageState createState() => _EmailAccountsPageState();
}

class _EmailAccountsPageState extends State<EmailAccountsPage> with RouteAware {
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    routeObserver.subscribe(this, ModalRoute.of(context)!);
    InactivityHandler().startTimer(context);
  }

  @override
  void dispose() {
    routeObserver.unsubscribe(this);
    InactivityHandler().stopTimer();
     _inactivityTimer?.cancel(); 
    super.dispose();
  }

// Variables pour gérer le timer d'inactivité
  Timer? _inactivityTimer;
  // 5 minutes d'inactivité
  DateTime _lastActivityTime = DateTime.now();
  // Réinitialiser le timer à chaque interaction de l'utilisateur
  void _resetInactivityTimer() {
    _lastActivityTime = DateTime.now();
    _inactivityTimer?.cancel(); // Annule le timer existant
    _startInactivityTimer(); // Redémarre le timer à chaque interaction
  }

  void _startInactivityTimer() {
    _inactivityTimer = Timer(Duration(minutes: 3), _checkInactivity);
  }

  void _checkInactivity() {
    if (DateTime.now().difference(_lastActivityTime) >= Duration(minutes: 3)) {
      _redirectToLogin();
    } else {
      _startInactivityTimer(); // Redémarre le timer si l'utilisateur est encore actif
    }
  }

  void _redirectToLogin() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setBool('isLoggedIn', false);
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => LoginScreen()),
    );
  }

  List<String> emailAccounts = [];

  InterstitialAd? _interstitialAd;

  bool _isInterstitialAdReady = false;
  @override
  void initState() {
    super.initState();
    InactivityHandler().stopTimer();
    print("timer stop");
    _loadEmailAccounts();
    _loadInterstitialAd();
    // Utiliser un délai pour s'assurer que l'annonce a le temps de se charger
    Future.delayed(Duration(seconds: 8), () {
      if (_isInterstitialAdReady) {
        _showInterstitialAd(); // Afficher l'annonce interstitielle si prête
      } else {
        print("L'annonce n'est toujours pas prête après 8 seconde");
      }
    });
  }

bool _isLoadingAd = false; // Empêche les requêtes multiples
int _retryAttempt = 0; // Compteur pour le délai progressif en cas d’échec

void _loadInterstitialAd() {
  if (_isLoadingAd || _isInterstitialAdReady) return; // Vérification pour éviter les doublons

  _isLoadingAd = true;

  InterstitialAd.load(
      adUnitId: 'ca-app-pub-3940256099942544/1033173712', // pour le test
   // adUnitId: 'ca-app-pub-2953223334752152/7172791315', // ID réel
    request: AdRequest(),
    adLoadCallback: InterstitialAdLoadCallback(
      onAdLoaded: (InterstitialAd ad) {
        _interstitialAd = ad;
        _isInterstitialAdReady = true;
        _isLoadingAd = false;
        _retryAttempt = 0; // Réinitialisation du compteur de tentatives

        // Gestion des événements de l'interstitiel
        ad.fullScreenContentCallback = FullScreenContentCallback(
          onAdDismissedFullScreenContent: (InterstitialAd ad) {
            ad.dispose();
            _isInterstitialAdReady = false;
          // 🟢 Ajout d'un délai avant de recharger pour éviter le spam
            Future.delayed(Duration(seconds: 10), _loadInterstitialAd);
          },
          onAdFailedToShowFullScreenContent: (InterstitialAd ad, AdError error) {
            ad.dispose();
            _isInterstitialAdReady = false;
          },
        );
      },
      onAdFailedToLoad: (LoadAdError error) {
        print('Échec du chargement: ${error.message}');
        _isInterstitialAdReady = false;
        _isLoadingAd = false;

        // Réessaye après un délai croissant (15s, 30s, 60s, max 2 min)
        _retryAttempt++;
        int delay = (5 * _retryAttempt).clamp(5, 60); // Entre 15 et 120 secondes
        Future.delayed(Duration(seconds: delay), _loadInterstitialAd);
      },
    ),
  );
}

// Fonction pour afficher l'interstitiel
void _showInterstitialAd() {
  if (_isInterstitialAdReady) {
    _interstitialAd?.show();
  } else {
    print('L\'annonce interstitielle n\'est pas prête');
  }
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
    return GestureDetector(
      onTap: () {
        // Réinitialisez le timer d'inactivité à chaque interaction
        setState(() {
          _resetInactivityTimer();
          print("timer annuler quiz");
        });
        InactivityHandler().userInteraction(context);
      },
      onPanUpdate: (details) {
        InactivityHandler().userInteraction(context);
        setState(() {
          _resetInactivityTimer();
          print("timer annuler quiz scrol");
        });
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text('Comptes email'),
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

                  return GestureDetector(
                    onTap: () {
                      // Réinitialisez le timer d'inactivité à chaque interaction
                      setState(() {
                        _resetInactivityTimer();
                        print("timer annuler quiz");
                      });
                      InactivityHandler().userInteraction(context);
                    },
                    onPanUpdate: (details) {
                      InactivityHandler().userInteraction(context);
                      setState(() {
                        _resetInactivityTimer();
                        print("timer annuler quiz scrol");
                      });
                    },
                    child: Card(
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
                                        content: SingleChildScrollView(
                                          child: Row(
                                            children: [
                                              Expanded(
                                                // Utilisez Expanded ici
                                                child: Text(
                                                  password,
                                                  overflow: TextOverflow
                                                      .ellipsis, // Pour couper le texte si nécessaire
                                                ),
                                              ),
                                              IconButton(
                                                onPressed: () {
                                                  if (password.isNotEmpty) {
                                                    _copyToClipboard(password);
                                                  }
                                                },
                                                icon: Icon(
                                                  Icons.copy,
                                                  color: colorScheme.primary,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        actions: [
                                          TextButton(
                                            onPressed: () =>
                                                Navigator.pop(context),
                                            child: Text('Fermer'),
                                          ),
                                        ],
                                      ));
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
                    ),
                  );
                },
              ),
      ),
    );
  }
}
