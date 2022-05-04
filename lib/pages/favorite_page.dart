// ignore_for_file: avoid_unnecessary_containers, prefer_const_constructors

import 'package:flutter/material.dart';

class FavoritePage extends StatefulWidget {
  const FavoritePage({ Key? key }) : super(key: key);

  @override
  State<FavoritePage> createState() => _FavoritePageState();
}

class _FavoritePageState extends State<FavoritePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
     appBar: AppBar(
       title: Text("Chants Favoris"),
       centerTitle: true,
       backgroundColor: Colors.blueGrey,
       elevation: 0.0,
       titleTextStyle: const TextStyle(
          color: Colors.white, 
          fontWeight: FontWeight.bold
          ), 
     ),
     body: ListView.builder(
       itemCount: 4,
       itemBuilder: (context, index) => favoriteCard(context)
       ), 
    );
  }


 Widget favoriteCard( BuildContext context) {

    double screenWidth = MediaQuery.of(context).size.width;
   return Container(
     padding: EdgeInsets.symmetric(vertical: 5.0, horizontal: 10.0),
     margin: EdgeInsets.only(
        top: screenWidth * 0.05, 
        left: screenWidth * 0.03,
        right: screenWidth * 0.03
        ),
        decoration: BoxDecoration(
          color: Colors.amber
        ),
     child: Row(
       mainAxisAlignment: MainAxisAlignment.spaceBetween,
       crossAxisAlignment: CrossAxisAlignment.center,
       children: [
         Container(
           child: Column(
             crossAxisAlignment: CrossAxisAlignment.start,
             // ignore: prefer_const_literals_to_create_immutables
             children: [
               Text("Melodie Joyeuse"),
               Text("01\n Redanmte mwen mouri sou lakwa"),
             ],
           ),
         ),
        Container(
           child: Column(
             crossAxisAlignment: CrossAxisAlignment.start,
             // ignore: prefer_const_literals_to_create_immutables
             children: [
               Text("kouple"),
               Text("4"),
             ],
           ),
         ),
         Container(
           child: Column(
             crossAxisAlignment: CrossAxisAlignment.end,
             children: const [
               Icon(Icons.favorite),
               Icon(Icons.share)
             ],
           ) ,)
       ],
     ),);
 } 
}