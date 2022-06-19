import 'package:chant_esperance/chantdesperance.dart';
import 'package:chant_esperance/data/chant_es_database.dart';
import 'package:chant_esperance/pages/nav_screen.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const ChantDesperance());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Chant Esperance',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const NavScreen(),
    );
  }
}
