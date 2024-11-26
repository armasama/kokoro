import 'package:flutter/material.dart';
import 'package:generateur_mdp/config/appColors.dart';
import 'package:generateur_mdp/splashScreen.dart';
import 'package:showcaseview/showcaseview.dart';


void main() {
  runApp(ShowCaseWidget(
    builder: (context) => MyApp(), // Ceci est correct
  ));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Générateur de mot de passe ',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: AppColors.Primary),
        useMaterial3: false,
      ),
      home: SplashScreen(),
    );
  }
}

ThemeData? themes() {
  return ThemeData(
    scaffoldBackgroundColor: Color(0XFFA23459),
    //  textTheme: GoogleFonts.montserratTextTheme(),
    // fontFamily: 'Montserrat',

    //fontFamily: 'Outfit',
    appBarTheme: const AppBarTheme(
        color: Color(0XFFA23459),
        elevation: 0,
        titleTextStyle: TextStyle(fontSize: 18, color: Colors.black),
        iconTheme: IconThemeData(
          color: Colors.white,
        )),
    // inputDecorationTheme: inputDecorationTheme(),
    colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
    useMaterial3: true,
    visualDensity: VisualDensity.adaptivePlatformDensity,
  );
}
