// ignore_for_file: prefer_const_constructors, unnecessary_this

import 'package:chant_esperance/pages/favorite_page.dart';
import 'package:chant_esperance/pages/home_page.dart';
import 'package:chant_esperance/pages/settings_page.dart';
import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';

import 'package:curved_navigation_bar/curved_navigation_bar.dart';

// import '../states/global_state_provider.dart';

class NavScreen extends StatefulWidget {
  const NavScreen({Key? key}) : super(key: key);

  @override
  State<NavScreen> createState() => _NavScreenState();
}

class _NavScreenState extends State<NavScreen> {
  int _selectedIndex = 0;
  final _screens = [HomePage(), FavoritePage(), SettingsPage()];
  @override
  Widget build(BuildContext context) {
    final items = <Widget>[
      Icon(Icons.home, size: 30.0),
      Icon(Icons.favorite, size: 30.0),
      Icon(Icons.settings, size: 30.0)
    ];
    // final state = Provider.of<GlobalStateProvider>(context);
    return Scaffold(
      extendBody: true,
      body: _screens[_selectedIndex],
      bottomNavigationBar: Theme(
        data: Theme.of(context).copyWith(
          iconTheme: IconThemeData(color: Colors.white)
        ),
        child: CurvedNavigationBar(
          color: Colors.amber,
          buttonBackgroundColor: Colors.green,
          backgroundColor: Colors.transparent,
          height: 70.0,
          animationCurve: Curves.easeInOut,
          animationDuration: Duration(milliseconds: 300),
          index: _selectedIndex,
          items: items,
          onTap: (index) => setState(() => this._selectedIndex = index),
            ),
      ),
    );
  }
}
