// ignore_for_file: prefer_typing_uninitialized_variables

import 'package:flutter/material.dart';

class PartPage extends StatelessWidget {
  final String mainTitle;
  const PartPage({ Key? key, required this.mainTitle }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(mainTitle),
        centerTitle: true, 
        backgroundColor: Colors.amber,
        titleTextStyle: const TextStyle(
          color: Colors.white, 
          fontWeight: FontWeight.bold
          ), 
        ),
      body: Column(children: [
        Center(child: Text(mainTitle),)
      ],),  
    );
  }
}