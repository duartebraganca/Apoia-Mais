import 'package:apoiamais/firebase_options.dart';
import 'package:apoiamais/view/appBar.dart';
import 'package:apoiamais/view/login/regi.dart';
import 'package:apoiamais/view/nav.dart';
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:apoiamais/view/login/login.dart';
import 'package:apoiamais/view/login/regi.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  ); // Initialize Firebase
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: RegisterPage());
  }
}
