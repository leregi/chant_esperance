// ignore_for_file: prefer_const_constructors

import 'package:chant_esperance/pages/favorite_page.dart';
import 'package:chant_esperance/pages/home_page.dart';
import 'package:chant_esperance/pages/settings_page.dart';
import 'package:flutter/material.dart';

class NavScreen extends StatefulWidget {
  const NavScreen({ Key? key }) : super(key: key);

  @override
  State<NavScreen> createState() => _NavScreenState();
}

class _NavScreenState extends State<NavScreen> {
  int _selectedIndex = 0;
  final _screens = [
    HomePage(), 
    FavoritePage(),
    SettingsPage()
      ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: _screens
            .asMap()
            .map((i, screen) => MapEntry(
              i, 
              Offstage(
                offstage: _selectedIndex != i, 
                child: screen
                )
                ))
                .values.toList()
      ), 
     bottomNavigationBar: BottomNavigationBar(
       type: BottomNavigationBarType.fixed,
       currentIndex: _selectedIndex,
       onTap: (i) => setState(() => _selectedIndex = i),
       selectedFontSize: 10.0,
       unselectedFontSize: 10.0,
       items: const [
         BottomNavigationBarItem(
           icon: Icon(Icons.home_outlined),
           activeIcon: Icon(Icons.home),
           label: "Accueil"
           ),
         BottomNavigationBarItem(
           icon: Icon(Icons.favorite_border_outlined),
           activeIcon: Icon(Icons.favorite),
           label: "Favoris"
           ),
          BottomNavigationBarItem(
           icon: Icon(Icons.settings_outlined),
           activeIcon: Icon(Icons.settings),
           label: "Parametres"
           )
       ]), 
    );
  }
}