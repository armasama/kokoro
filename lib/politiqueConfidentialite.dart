import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:generateur_mdp/main.dart';
import 'package:generateur_mdp/model/inactive.dart';

class PrivacyPolicyPage extends StatefulWidget {
  final VoidCallback? onReturn; 
   const PrivacyPolicyPage({Key? key, this.onReturn}) : super(key: key);

  @override
  _PrivacyPolicyPageState createState() => _PrivacyPolicyPageState();
}

class _PrivacyPolicyPageState extends State<PrivacyPolicyPage> with RouteAware {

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
    super.dispose();
  }
  String _htmlContent = '';

  @override
  void initState() {
    super.initState();
    _loadHtmlContent();
  }

  // Charger le contenu HTML à partir du fichier local
  void _loadHtmlContent() async {
    final content = await rootBundle.loadString('assets/privacy_policy.html');
    setState(() {
      _htmlContent = content;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Politique de Confidentialité'),
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () {
            if (widget.onReturn != null) {
              widget.onReturn!(); // Appeler le callback de retour
            } else {
              Navigator.pop(context); // Retour classique si aucun callback
            }
          },
        ),
      ),
      body: _htmlContent.isEmpty
          ? Center(child: CircularProgressIndicator()) // Afficher un loader si le contenu est en cours de chargement
          : SingleChildScrollView(
              child: Html(data: _htmlContent), // Afficher le contenu HTML
            ),
    );
  }
}
