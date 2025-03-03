import 'package:flutter/widgets.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:timezone/data/latest_all.dart' as tzdata;
import 'package:permission_handler/permission_handler.dart';

class NotificationService {
  static final FlutterLocalNotificationsPlugin _notificationsPlugin =
      FlutterLocalNotificationsPlugin();

  static Future<void> init() async {
    WidgetsFlutterBinding.ensureInitialized();

    tzdata.initializeTimeZones();
    print("Initialisation des fuseaux horaires terminée");
    // Demander la permission pour les notifications
    await _requestNotificationPermission();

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

  static Future<void> _requestNotificationPermission() async {
    // Demander la permission pour Android 13+
    if (await Permission.notification.request().isGranted) {
      print("Permission de notification accordée");
    } else {
      print("Permission de notification refusée");
    }

    // Demander la permission pour iOS
    final iosPermissionStatus = await Permission.notification.request();
    if (iosPermissionStatus.isGranted) {
      print("Permission iOS accordée");
    } else {
      print("Permission iOS refusée");
    }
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
      "Revenez découvrir les nouveautés",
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
      'Renouvelez vos mots de passe !',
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
        prefs.getInt('firstLaunchDate') ??
            DateTime.now().millisecondsSinceEpoch);
    final difference = now.difference(savedDate).inDays;

    if (difference >= 30) {
      await showPasswordChangeNotification();
      await prefs.setInt(
          'firstLaunchDate', DateTime.now().millisecondsSinceEpoch);
    }
  }

// static Future<void> checkAndScheduleReminder() async {
//   final prefs = await SharedPreferences.getInstance();
//   final firstLaunch = prefs.getInt('firstLaunchDate');

//   if (firstLaunch == null) {
//     // 🔹 Simule une installation il y a 2 secondes pour les tests
//     final simulatedDate =
//         DateTime.now().subtract(Duration(seconds: 2)).millisecondsSinceEpoch;
//     await prefs.setInt('firstLaunchDate', simulatedDate);
//   }

//   final now = DateTime.now();
//   final savedDate = DateTime.fromMillisecondsSinceEpoch(
//       prefs.getInt('firstLaunchDate') ?? DateTime.now().millisecondsSinceEpoch);
//   final difference = now.difference(savedDate).inSeconds; // 🔹 Utilise des secondes

//   if (difference >= 2) { // 🔹 Vérifie si 2 secondes ou plus se sont écoulées
//     await showPasswordChangeNotification();
//     await prefs.setInt('firstLaunchDate', DateTime.now().millisecondsSinceEpoch);
//     print("Notification envoyée après $difference secondes.");
//   } else {
//     print("Seulement $difference secondes écoulées (moins de 2 secondes).");
//   }
// }
}
