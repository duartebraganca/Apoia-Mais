import 'package:apoiamais/view/events/events_view.dart';
import 'package:apoiamais/view/explore/ctypes_view.dart';
import 'package:apoiamais/view/explore/explore_view.dart';
import 'package:apoiamais/view/profile/profile_view.dart';
import 'package:flutter/material.dart';

class Nav extends StatefulWidget {
  const Nav({super.key});

  @override
  State<Nav> createState() => _NavState();
}

class _NavState extends State<Nav> {
  int currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: NavigationBar(
        onDestinationSelected: (int index) {
          setState(() {
            currentIndex = index;
          });
        },
        selectedIndex: currentIndex,
        destinations: const <Widget>[
          NavigationDestination(
            icon: Icon(Icons.holiday_village),
            label: 'Explore',
          ),
          NavigationDestination(icon: Icon(Icons.location_on), label: 'Events'),
          NavigationDestination(
            icon: Icon(Icons.account_circle),
            label: 'Account',
          ),
        ],
      ),
      body: <Widget>[CTypesView(), EventsView(), ProfileView()][currentIndex],
    );
  }
}
