import 'package:flutter/material.dart';
import 'package:showcaseview/showcaseview.dart';

void main() {
  runApp(ShowCaseWidget(
    builder: (context) => MyApp(), // Ceci est correct
  ));
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  final GlobalKey _firstButtonKey = GlobalKey();
  final GlobalKey _secondButtonKey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Home Tutorial")),
      body: ShowCaseWidget(
        builder: 
           (context) => Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Showcase(
                  key: _firstButtonKey,
                  title: "Bouton 1",
                  description: "Ce bouton permet de faire une action spécifique.",
                  child: ElevatedButton(
                    onPressed: () {},
                    child: Text("Bouton 1"),
                  ),
                ),
                SizedBox(height: 20),
                Showcase(
                  key: _secondButtonKey,
                  title: "Bouton 2",
                  description: "Ce bouton permet d'effectuer une autre tâche.",
                  child: ElevatedButton(
                    onPressed: () {},
                    child: Text("Bouton 2"),
                  ),
                ),
                SizedBox(height: 20),
                ElevatedButton(
                  onPressed: () {
                    ShowCaseWidget.of(context)?.startShowCase([_firstButtonKey, _secondButtonKey]);
                  },
                  child: Text("Démarrer le tutoriel"),
                ),
              ],
            ),
          ),
      
      ),
    );
  }
}
