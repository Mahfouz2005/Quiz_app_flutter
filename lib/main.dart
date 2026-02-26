import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_application_1/screens/welcom_screen.dart';
import 'firebase_options.dart'; // généré par flutterfire configure
import 'package:flutter_application_1/screens/inscription_page.dart'; // page d'authentification

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: WelcomeScreen(), // page que tu vas créer pour login/signup
    );
  }
}
