// import 'package:flutter/material.dart';
// import 'package:generateur_mdp/config/appColors.dart';
// import 'package:generateur_mdp/model/inactive.dart';
// import 'package:generateur_mdp/services/notif.dart';
// import 'package:generateur_mdp/splashScreen.dart';
// import 'package:generateur_mdp/config/theme_provider.dart';
// import 'package:permission_handler/permission_handler.dart';
// import 'package:provider/provider.dart';
// import 'package:workmanager/workmanager.dart';

// final RouteObserver<ModalRoute<void>> routeObserver =
//     RouteObserver<ModalRoute<void>>();

// void callbackDispatcher() {
//   Workmanager().executeTask((task, inputData) async {
//     try {
//       await NotificationService.init();

//       if (task == "daily_reminder") {
//          print("Déclenchement de la notification quotidienne");
//         await NotificationService.showReminderNotification();
//       } else if (task == "password_change_reminder") {
//         print("Vérification du renouvellement de mot de passe");
//         await NotificationService.checkAndScheduleReminder();
//       }

//       return Future.value(true);
//     } catch (e) {
//       // Gérer l'erreur de manière propre sans l'afficher dans la notification utilisateur
//       print("Erreur lors de l'exécution de la tâche: ${e.toString()}");
//       _handleError(e as Exception);
//       return Future.value(false);
//     }
//   });
// }

// void _handleError(Exception error) {
//   // Ici, nous gérons les erreurs de manière propre, mais nous ne les envoyons pas dans les notifications
//   print('Erreur dans le callbackDispatcher: ${error.toString()}');
//   // Tu peux aussi loguer l'erreur pour un débogage plus détaillé si nécessaire
// }

// void main() async {
//   WidgetsFlutterBinding.ensureInitialized();

//   await NotificationService.init();

//   // Vérifier et demander les permissions de notification
//   final status = await Permission.notification.status;
//   if (!status.isGranted) {
//     await Permission.notification.request();
//   }

//   Workmanager().initialize(callbackDispatcher, isInDebugMode: true);// mettre false en production

//   // 🔹 Notification de rappel tous les 2 jours
//   Workmanager().registerPeriodicTask(
//     "daily_reminder",
//     "showDailyReminder",
//     frequency: Duration(days: 2),
//   );

//   // 🔹 Notification de renouvellement après 30 jours
//   Workmanager().registerPeriodicTask(
//     "password_change_reminder",
//     "checkPasswordReminder",
//     frequency: Duration(days: 15),
//   );

//   runApp(
//     ChangeNotifierProvider(
//       create: (_) => ThemeProvider(),
//       child: const MyApp(),
//     ),
//   );
// }

// class MyApp extends StatefulWidget {
//   const MyApp({
//     super.key,
//   });

//   @override
//   State<MyApp> createState() => _MyAppState();
// }

// class _MyAppState extends State<MyApp> {
//   @override
//   void initState() {
//     super.initState();
//   }

//   @override
//   Widget build(BuildContext context) {
//     final themeProvider = Provider.of<ThemeProvider>(context);
//     return GestureDetector(
//       onTap: () => InactivityHandler().userInteraction(context),
//       onPanDown: (_) => InactivityHandler().userInteraction(context),
//       child: MaterialApp(
//         title: 'Générateur de mot de passe',
//         navigatorObservers: [routeObserver],
//         debugShowCheckedModeBanner: false,
//         theme: lightTheme(),
//         darkTheme: darkTheme(),
//         themeMode: themeProvider.themeMode,
//         home: SplashScreen(),
//         //  home: SplashScreen(toggleTheme: toggleTheme),
//       ),
//     );
//   }
// }

// ThemeData lightTheme() {
//   return ThemeData(
//     scaffoldBackgroundColor: Colors.white,
//     colorScheme: ColorScheme.fromSeed(
//         seedColor: AppColors.Primary, brightness: Brightness.light),
//     useMaterial3: false,
//   );
// }

// ThemeData darkTheme() {
//   return ThemeData(
//     scaffoldBackgroundColor: Colors.black,
//     colorScheme: ColorScheme.fromSeed(
//         seedColor: AppColors.Primary, brightness: Brightness.dark),
//     useMaterial3: false,
//   );
// }

// ThemeData? themes() {
//   return ThemeData(
//     scaffoldBackgroundColor: Color(0XFFA23459),
//     //  textTheme: GoogleFonts.montserratTextTheme(),
//     // fontFamily: 'Montserrat',

//     //fontFamily: 'Outfit',
//     appBarTheme: const AppBarTheme(
//         color: Color(0XFFA23459),
//         elevation: 0,
//         titleTextStyle: TextStyle(fontSize: 18, color: Colors.black),
//         iconTheme: IconThemeData(
//           color: Colors.white,
//         )),
//     // inputDecorationTheme: inputDecorationTheme(),
//     colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
//     useMaterial3: true,
//     visualDensity: VisualDensity.adaptivePlatformDensity,
//   );
// }

import 'package:flutter/material.dart';
import 'package:generateur_mdp/config/appColors.dart';
import 'package:generateur_mdp/model/inactive.dart';
import 'package:generateur_mdp/services/notif.dart';
import 'package:generateur_mdp/splashScreen.dart';
import 'package:generateur_mdp/config/theme_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:provider/provider.dart';
import 'package:workmanager/workmanager.dart';

final RouteObserver<ModalRoute<void>> routeObserver =
    RouteObserver<ModalRoute<void>>();

@pragma('vm:entry-point')
void callbackDispatcher() {
  Workmanager().executeTask((task, inputData) async {
    try {
      //  await NotificationService.init();

      print("Tâche reçue : $task");
      print("Données reçues : $inputData");

      switch (task) {
        case "daily_reminder":
          print("Déclenchement de la notification quotidienne");
          await NotificationService.showReminderNotification();
          break;

        case "password_change_reminder":
          print("Vérification du renouvellement de mot de passe");
          await NotificationService.checkAndScheduleReminder();
          break;

        default:
          print("Tâche inconnue : $task");
          break;
      }

      return Future.value(true);
    } catch (e) {
      print("Erreur lors de l'exécution de la tâche: ${e.toString()}");
      _handleError(e as Exception);
      return Future.value(false);
    }
  });
}

void _handleError(Exception error) {
  print('Erreur dans le callbackDispatcher: ${error.toString()}');
}

Future<void> requestPermissions() async {
  if (await Permission.ignoreBatteryOptimizations.isDenied) {
    await Permission.ignoreBatteryOptimizations.request();
  }
  if (await Permission.scheduleExactAlarm.isDenied) {
    await Permission.scheduleExactAlarm.request();
  }
}

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await requestPermissions();

//await NotificationService.init();

  Workmanager().initialize(
    callbackDispatcher,
    isInDebugMode: false, // Mettre à false en production
  );

  // 🔹 Planification de la notification quotidienne
  Workmanager().registerPeriodicTask(
    "daily_reminder_task",
    "daily_reminder",
    // frequency: Duration(days: 2),
    frequency: Duration(minutes: 15),
    existingWorkPolicy: ExistingWorkPolicy.replace, // Évite les doublons
    inputData: {"message": "N'oubliez pas de vérifier vos mots de passe"},
  );

  // 🔹 Planification du rappel de renouvellement après 30 jours
  Workmanager().registerPeriodicTask(
    "password_change_reminder_task",
    "password_change_reminder",
    // frequency: Duration(days: 15),
    frequency: Duration(minutes: 15),
    existingWorkPolicy: ExistingWorkPolicy.replace,
    inputData: {"reminder": "Changez vos mots de passe !"},
  );

  runApp(
    ChangeNotifierProvider(
      create: (_) => ThemeProvider(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    return GestureDetector(
      onTap: () => InactivityHandler().userInteraction(context),
      onPanDown: (_) => InactivityHandler().userInteraction(context),
      child: MaterialApp(
        title: 'Générateur de mot de passe',
        navigatorObservers: [routeObserver],
        debugShowCheckedModeBanner: false,
        theme: lightTheme(),
        darkTheme: darkTheme(),
        themeMode: themeProvider.themeMode,
        home: SplashScreen(),
      ),
    );
  }
}

ThemeData lightTheme() {
  return ThemeData(
    scaffoldBackgroundColor: Colors.white,
    colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.Primary, brightness: Brightness.light),
    useMaterial3: false,
  );
}

ThemeData darkTheme() {
  return ThemeData(
    scaffoldBackgroundColor: Colors.black,
    colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.Primary, brightness: Brightness.dark),
    useMaterial3: false,
  );
}
