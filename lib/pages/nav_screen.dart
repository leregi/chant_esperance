import 'package:chant_esperance/pages/favorite_page.dart';
import 'package:chant_esperance/pages/home_page.dart';
import 'package:chant_esperance/pages/settings_page.dart';
import 'package:flutter/material.dart';
import 'package:curved_navigation_bar/curved_navigation_bar.dart';

class NavScreen extends StatefulWidget {
  const NavScreen({Key? key}) : super(key: key);

  @override
  State<NavScreen> createState() => _NavScreenState();
}

class _NavScreenState extends State<NavScreen> {
  int _selectedIndex = 0;
  final _screens = [
    const HomePage(),
    const FavoritePage(),
    const SettingsPage(),
  ];

  @override
  Widget build(BuildContext context) {
    final items = <Widget>[
      const Icon(Icons.home, size: 30.0),
      const Icon(Icons.favorite, size: 30.0),
      const Icon(Icons.settings, size: 30.0)
    ];
    return Scaffold(
      extendBody: true,
      body: _screens[_selectedIndex],
      bottomNavigationBar: Theme(
        data: Theme.of(context)
            .copyWith(iconTheme: const IconThemeData(color: Colors.white)),
        child: CurvedNavigationBar(
          color: Colors.amber,
          buttonBackgroundColor: Colors.green,
          backgroundColor: Colors.transparent,
          height: 70.0,
          animationCurve: Curves.easeInOut,
          animationDuration: const Duration(milliseconds: 300),
          index: _selectedIndex,
          items: items,
          onTap: (index) => setState(() => _selectedIndex = index),
        ),
      ),
    );
  }
}
