import 'package:daymate/firebase_options.dart';
import 'package:daymate/home.dart';
import 'package:daymate/login.dart';
import 'package:daymate/signup.dart';
import 'package:daymate/splash.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:timezone/data/latest.dart' as tz;
import 'package:timezone/timezone.dart' as tz;

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  tz.initializeTimeZones();
  tz.setLocalLocation(tz.getLocation('Asia/Kolkata'));
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      routes: {
        '/': (content) => Splash(),
        '/signup': (content) => Signup(),
        '/login': (content) => Login(),
        '/home': (content) => Home(),
      },
    ),
  );
}
