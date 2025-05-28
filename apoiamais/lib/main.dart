import 'package:apoiamais/view/login/auth_layout.dart';
import 'package:flutter/material.dart';
import 'package:apoiamais/view/login/choose_register.dart';
import 'package:apoiamais/firebase_options.dart';
import 'package:firebase_core/firebase_core.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: AuthLayout());
  }
}
