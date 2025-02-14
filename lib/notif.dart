
//premiere version commentee
// import 'package:flutter_local_notifications/flutter_local_notifications.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:timezone/data/latest_all.dart' as tzdata;
// import 'package:timezone/timezone.dart' as tz;

// class NotificationService {
//   static final FlutterLocalNotificationsPlugin _notificationsPlugin =
//       FlutterLocalNotificationsPlugin();

//   static Future<void> init() async {
//     tzdata.initializeTimeZones();

//     const AndroidInitializationSettings androidSettings =
//         AndroidInitializationSettings('@mipmap/ic_launcher');

//     final InitializationSettings settings = InitializationSettings(
//       android: androidSettings,
//       iOS: DarwinInitializationSettings(),
//     );

//     await _notificationsPlugin.initialize(settings);
//   }

//   static Future<void> showNotification() async {
//     const AndroidNotificationDetails androidDetails =
//         AndroidNotificationDetails(
//       'renouvellement_mdp',
//       'Rappel de renouvellement',
//       importance: Importance.high,
//       priority: Priority.high,
//     );

//     const NotificationDetails details = NotificationDetails(
//       android: androidDetails,
//       iOS: DarwinNotificationDetails(),
//     );

//     await _notificationsPlugin.show(
//       0,
//       '🔐 Sécurité des mots de passe',
//       'Il est temps de renouveler vos mots de passe pour rester protégé !',
//       details,
//     );
//   }

//   static Future<void> checkAndScheduleReminder() async {
//     final prefs = await SharedPreferences.getInstance();
//     final firstLaunch = prefs.getInt('firstLaunchDate');

//    if (firstLaunch == null) {
//   // Pour les anciens utilisateurs, on simule une installation il y a 15 jours
//   final simulatedDate = DateTime.now().subtract(Duration(days: 15)).millisecondsSinceEpoch;
//   await prefs.setInt('firstLaunchDate', simulatedDate);
// }


//     final now = DateTime.now();
//     final savedDate = DateTime.fromMillisecondsSinceEpoch(firstLaunch!);
//     final difference = now.difference(savedDate).inDays;

//     if (difference >= 30) {
//       // Envoie une notification si 30 jours sont passés
//       await showNotification();
//       // Met à jour la date pour éviter les notifications répétées
//       await prefs.setInt('firstLaunchDate', DateTime.now().millisecondsSinceEpoch);
//     }
//   }
// }



//deuxieme version commentee

// import 'package:flutter_local_notifications/flutter_local_notifications.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:timezone/data/latest_all.dart' as tzdata;
// import 'package:timezone/timezone.dart' as tz;

// class NotificationService {
//   static final FlutterLocalNotificationsPlugin _notificationsPlugin =
//       FlutterLocalNotificationsPlugin();

//   static Future<void> init() async {
//     tzdata.initializeTimeZones();

//     const AndroidInitializationSettings androidSettings =
//         AndroidInitializationSettings('@mipmap/ko');

//     final InitializationSettings settings = InitializationSettings(
//       android: androidSettings,
//       iOS: DarwinInitializationSettings(),
//     );

//     await _notificationsPlugin.initialize(settings);
//   }

//   static Future<void> showNotification() async {
//     const AndroidNotificationDetails androidDetails =
//         AndroidNotificationDetails(
//       'renouvellement_mdp',
//       'Rappel de renouvellement',
//       importance: Importance.high,
//       priority: Priority.high,
//     );

//     const NotificationDetails details = NotificationDetails(
//       android: androidDetails,
//       iOS: DarwinNotificationDetails(),
//     );

//     await _notificationsPlugin.show(
//       0,
//       '🔐 Sécurité des mots de passe',
//       'Il est temps de renouveler vos mots de passe pour rester protégé !',
//       details,
//     );
//   }

//   static Future<void> checkAndScheduleReminder() async {
//     final prefs = await SharedPreferences.getInstance();
//     final firstLaunch = prefs.getInt('firstLaunchDate');

//     if (firstLaunch == null) {
//       // Pour les anciens utilisateurs, on simule une installation il y a 1 minute
//       final simulatedDate = DateTime.now().subtract(Duration(minutes: 1)).millisecondsSinceEpoch;
//       await prefs.setInt('firstLaunchDate', simulatedDate);
//     }

//     final now = DateTime.now();
//     final savedDate = DateTime.fromMillisecondsSinceEpoch(prefs.getInt('firstLaunchDate')!);
//     final difference = now.difference(savedDate).inMinutes; // ⏳ Test avec minutes

//     if (difference >= 1) {  // ⏳ TEST : Notification après 1 minute
//       await showNotification();
//       await prefs.setInt('firstLaunchDate', DateTime.now().millisecondsSinceEpoch);
//     }
//   }
// }

import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:timezone/data/latest_all.dart' as tzdata;
import 'package:timezone/timezone.dart' as tz;

class NotificationService {
  static final FlutterLocalNotificationsPlugin _notificationsPlugin =
      FlutterLocalNotificationsPlugin();

  static Future<void> init() async {
  tzdata.initializeTimeZones();

  const AndroidInitializationSettings androidSettings =
      AndroidInitializationSettings('@mipmap/ko');

  final InitializationSettings settings = InitializationSettings(
    android: androidSettings,
    iOS: DarwinInitializationSettings(),
  );

  await _notificationsPlugin.initialize(
    settings,
    onDidReceiveNotificationResponse: (NotificationResponse response) {
      // Ouvre simplement l'application sans forcer une page spécifique
      print("Notification cliquée ! L'application s'ouvre.");
    },
  );
}


  static Future<void> showReminderNotification() async {
    const AndroidNotificationDetails androidDetails =
        AndroidNotificationDetails(
      'daily_reminder',
      'Rappel d\'utilisation',
      importance: Importance.high,
      priority: Priority.high,
    );

    const NotificationDetails details = NotificationDetails(
      android: androidDetails,
      iOS: DarwinNotificationDetails(),
    );

    await _notificationsPlugin.show(
      0,
      '🔔 On pense à vous !',
      'Vous n\'avez pas utilisé votre application depuis un moment. Venez voir les nouveautés !',
      details,
    );
  }

  static Future<void> showPasswordChangeNotification() async {
    const AndroidNotificationDetails androidDetails =
        AndroidNotificationDetails(
      'password_renewal',
      'Rappel de renouvellement de mot de passe',
      importance: Importance.high,
      priority: Priority.high,
    );

    const NotificationDetails details = NotificationDetails(
      android: androidDetails,
      iOS: DarwinNotificationDetails(),
    );

    await _notificationsPlugin.show(
      1,
      '🔐 Sécurité des mots de passe',
      'Il est temps de renouveler vos mots de passe pour rester protégé !',
      details,
    );
  }

  static Future<void> checkAndScheduleReminder() async {
    final prefs = await SharedPreferences.getInstance();
    final firstLaunch = prefs.getInt('firstLaunchDate');

    if (firstLaunch == null) {
      // 🔹 Simule une installation il y a 15 jours pour les anciens utilisateurs
      final simulatedDate =
          DateTime.now().subtract(Duration(days: 15)).millisecondsSinceEpoch;
      await prefs.setInt('firstLaunchDate', simulatedDate);
    }

    final now = DateTime.now();
    final savedDate = DateTime.fromMillisecondsSinceEpoch(
        prefs.getInt('firstLaunchDate') ?? DateTime.now().millisecondsSinceEpoch);
    final difference = now.difference(savedDate).inDays;

    if (difference >= 30) {
      await showPasswordChangeNotification();
      await prefs.setInt('firstLaunchDate', DateTime.now().millisecondsSinceEpoch);
    }
  }
}

