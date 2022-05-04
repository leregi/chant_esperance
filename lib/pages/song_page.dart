// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';

class SongPage extends StatefulWidget {
  const SongPage({ Key? key }) : super(key: key);

  @override
  State<SongPage> createState() => _SongPageState();
}

class _SongPageState extends State<SongPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(child: Text("Reginadld")),
    );
  }
}