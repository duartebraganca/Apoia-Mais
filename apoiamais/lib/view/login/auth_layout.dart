import 'package:apoiamais/auth.dart';
import 'package:apoiamais/view/login/login.dart';
import 'package:flutter/material.dart';
import 'package:apoiamais/view/explore/explore_view.dart';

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
            if (snapshot.connectionState == ConnectionState.waiting) {
              print("bruhmoment");
            }
            if (snapshot.hasData) {
              widget = const ExploreView();
            } else {
              widget = const LoginPage();
            }
            return widget;
          },
        );
      },
    );
  }
}
