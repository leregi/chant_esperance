// ignore_for_file: prefer_const_constructors, avoid_unnecessary_containers

import 'package:chant_esperance/pages/part_page.dart';
import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({ Key? key }) : super(key: key);

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final titles = [ 
    { "id": 1, "title" : "Premiere Partie" } , 
    { "id": 2, "title" : "Deuxieme Partie" } 
    ];

  MaterialColor partOneColor = Colors.red;
  MaterialAccentColor partTwoColor = Colors.amberAccent;
  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    int index = 0;
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: titles.map((data) { 
          index ++;
          return InkWell(
            onTap: () {
             Navigator.push(
               context, 
               MaterialPageRoute(
                 builder: (context) => PartPage(
                   mainTitle: data["title"].toString(),
                   ),
                   ),
              ); 
            },
            child: Container(
              margin: EdgeInsets.only(left: screenWidth * 0.10, right: screenWidth * 0.10, bottom: screenWidth * 0.09),
              height: 200.0,
              decoration: BoxDecoration(
                color: index == 1 ? partOneColor : partTwoColor,
                borderRadius: index == 1 ?  BorderRadius.only(topLeft: Radius.circular(30.0)) : BorderRadius.only(bottomRight: Radius.circular(30.0))
              ),
              child: Center(child: Text(data["title"].toString()),),
            ),
          ); 
          
          }).toList(),),
    );
  }






//  [
//         InkWell(
//           onTap: (){
//             print("clicked");
//           },
//           child: Container(
//             height: 200.0,
//             margin: EdgeInsets.symmetric(horizontal: 30.0,),
//             decoration: BoxDecoration(color: Colors.red, 
//             borderRadius: BorderRadius.only(topLeft: Radius.circular(30.0),
//             ),
//             ),
//             child: Center(child: Text("Premiere Partie")),
//           ),
//         ),
//         SizedBox(height: 20.0,),
//         Container(
//           height: 200.0,
//           margin: EdgeInsets.symmetric(horizontal: 30.0,),
//           decoration: BoxDecoration(color: Colors.red, 
//           borderRadius: BorderRadius.only(bottomRight: Radius.circular(30.0),
//           ),
//           ),
//           child: Center(child: Text("Deuxieme Partie")),
//         )
//       ]

  Widget partContainer() =>  InkWell(
          onTap: (){
            print("clicked");
          },
          child: Container(
            height: 200.0,
            margin: EdgeInsets.symmetric(horizontal: 30.0,),
            decoration: BoxDecoration(color: Colors.red, 
            borderRadius: BorderRadius.only(topLeft: Radius.circular(30.0),
            ),
            ),
            child: Center(child: Text("Premiere Partie")),
          ),
        );
}