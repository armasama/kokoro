import 'package:flutter/material.dart';
import 'package:generateur_mdp/config/appColors.dart';
import 'package:generateur_mdp/model/inactive.dart';
import 'package:generateur_mdp/notif.dart';
import 'package:generateur_mdp/splashScreen.dart';
import 'package:generateur_mdp/theme_provider.dart';
import 'package:provider/provider.dart';
import 'package:workmanager/workmanager.dart';



// void main() {
//   runApp(ShowCaseWidget(
//     builder: (context) => MyApp(), // Ceci est correct
//   ));
// }

final RouteObserver<ModalRoute<void>> routeObserver = RouteObserver<ModalRoute<void>>();

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   // This widget is the root of your application.
//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onTap: () => InactivityHandler().userInteraction(context),
//       onPanDown: (_) => InactivityHandler().userInteraction(context),
//       child: MaterialApp(
//         title: 'Générateur de mot de passe ',
//           navigatorObservers: [routeObserver], 
//         debugShowCheckedModeBanner: false,
//         theme: ThemeData(
//           colorScheme: ColorScheme.fromSeed(seedColor: AppColors.Primary),
//           useMaterial3: false,
//         ),
//         home: SplashScreen(),
//       ),
//     );
//   }
// }

//ancien callback probleme
// void callbackDispatcher() {
//   Workmanager().executeTask((task, inputData) async {
//     await NotificationService.init();

//     if (task == "daily_reminder") {
//       await NotificationService.showReminderNotification();
//     } else if (task == "password_change_reminder") {
//       await NotificationService.checkAndScheduleReminder();
//     }

//     return Future.value(true);
//   });
// }

void callbackDispatcher() {
  Workmanager().executeTask((task, inputData) async {
    try {
      await NotificationService.init();

      if (task == "daily_reminder") {
        await NotificationService.showReminderNotification();
      } else if (task == "password_change_reminder") {
        await NotificationService.checkAndScheduleReminder();
      }

      return Future.value(true);
    } catch (e) {
      print('Error in callbackDispatcher: $e');
      return Future.value(true);
    }
  });
}


void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await NotificationService.init();
  Workmanager().initialize(callbackDispatcher, isInDebugMode: true);

  // 🔹 Notification de rappel tous les 2 jours
  Workmanager().registerPeriodicTask(
    "daily_reminder",
    "showDailyReminder",
    frequency: Duration(days: 2),
  );

  // 🔹 Notification de renouvellement après 30 jours
  Workmanager().registerPeriodicTask(
    "password_change_reminder",
    "checkPasswordReminder",
    frequency: Duration(days: 15),
  );

  runApp(
   ChangeNotifierProvider(
      create: (_) => ThemeProvider(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatefulWidget {
 
  const MyApp({super.key, });

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
 
  @override
  void initState() {
    super.initState();

  }

 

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
      //  home: SplashScreen(toggleTheme: toggleTheme),
      ),
    );
  }
}

ThemeData lightTheme() {
  return ThemeData(
    scaffoldBackgroundColor: Colors.white,
    colorScheme: ColorScheme.fromSeed(seedColor: AppColors.Primary, brightness: Brightness.light),
    useMaterial3: false,
  );
}

ThemeData darkTheme() {
  return ThemeData(
    scaffoldBackgroundColor: Colors.black,
    colorScheme: ColorScheme.fromSeed(seedColor: AppColors.Primary, brightness: Brightness.dark),
    useMaterial3: false,
  );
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
