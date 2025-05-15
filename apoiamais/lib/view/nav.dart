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
  
  // Add a controller for the explore section
  final PageController exploreController = PageController(initialPage: 0);
  bool showingExploreView = false;

  // Add a method to navigate to ExploreView
  void navigateToExplore() {
    if (!showingExploreView) {
      setState(() {
        showingExploreView = true;
      });
    }
  }
  
  // Add a method to go back to CTypesView
  void navigateToCategories() {
    if (showingExploreView) {
      setState(() {
        showingExploreView = false;
      });
    }
  }

  @override
  void dispose() {
    exploreController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: NavigationBar(
        onDestinationSelected: (int index) {
          setState(() {
            currentIndex = index;
            // Reset explore view when switching tabs
            if (currentIndex == 0) {
              showingExploreView = false;
            }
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
      body: IndexedStack(
        index: currentIndex,
        children: <Widget>[
          // Explore tab content
          showingExploreView 
              ? ExploreView(onBackPressed: navigateToCategories) 
              : CTypesView(onCategorySelected: navigateToExplore),
          // Events tab
          const EventsView(),
          // Profile tab
          const ProfileView(),
        ],
      ),
    );
  }
}
