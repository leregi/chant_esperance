// ignore_for_file: prefer_const_constructors

import 'package:chant_esperance/pages/favorite_page.dart';
import 'package:chant_esperance/pages/home_page.dart';
import 'package:chant_esperance/pages/settings_page.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../states/global_state_provider.dart';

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
    final state = Provider.of<GlobalStateProvider>(context);
    return Scaffold(
      body: Stack(
          children: _screens
              .asMap()
              .map((i, screen) => MapEntry(
                  i, Offstage(offstage: _selectedIndex != i, child: screen)))
              .values
              .toList()),
      bottomNavigationBar: BottomNavigationBar(
          type: BottomNavigationBarType.fixed,
          currentIndex: _selectedIndex,
          onTap: (i) => setState(() => _selectedIndex = i),
          selectedFontSize: state.customFontSize,
          unselectedFontSize: 10.0,
          items: [
            BottomNavigationBarItem(
                icon: Icon(
                  Icons.home_outlined,
                  size: state.customFontSize,
                ),
                activeIcon: Icon(
                  Icons.home,
                  size: state.customFontSize,
                ),
                label: "Accueill"),
            BottomNavigationBarItem(
                icon: Icon(Icons.favorite_border_outlined,
                    size: state.customFontSize),
                activeIcon: Icon(Icons.favorite, size: state.customFontSize),
                label: "Favoris"),
            BottomNavigationBarItem(
                icon: Icon(Icons.settings_outlined, size: state.customFontSize),
                activeIcon: Icon(Icons.settings, size: state.customFontSize),
                label: "Parametres")
          ]),
    );
  }
}
