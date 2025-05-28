import 'package:apoiamais/auth.dart';
import 'package:apoiamais/view/appBar.dart';
import 'package:apoiamais/view/login/choose_register.dart';
import 'package:apoiamais/view/login/login.dart';
import 'package:apoiamais/view/nav.dart';
import 'package:flutter/material.dart';

class AuthLayout extends StatelessWidget {
  const AuthLayout({super.key, this.pageIfNotConnected});

  final Widget? pageIfNotConnected;

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: authService,
      builder: (context, authService, child) {
        return StreamBuilder(
          stream: authService.authStateChanges,
          builder: (context, snapshot) {
            Widget widget;
            if (snapshot.hasData) {
              widget =  MaterialApp(
                home: Scaffold(appBar: SharedAppBar(), body: Nav()));
            } else {
              widget = const RegisterTypePage();
            }
            return widget;
          },
        );
      },
    );
  }
}
