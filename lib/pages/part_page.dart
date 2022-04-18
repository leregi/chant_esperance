// ignore_for_file: prefer_typing_uninitialized_variables, prefer_const_constructors, avoid_unnecessary_containers

import 'package:chant_esperance/pages/sub_part_page.dart';
import 'package:flutter/material.dart';

class PartPage extends StatefulWidget {
  final String mainTitle;
  const PartPage({ Key? key, required this.mainTitle }) : super(key: key);

  @override
  _PartPageState createState() => _PartPageState(); 
}

class _PartPageState extends State<PartPage> {
  
  final  _sections = [
    { "id": 1, "title": "Chant d'Esperance", "number": 335 },
    { "id": 2, "title": "Melodies Joyeuses Francais", "number": 335 },
    { "id": 3, "title": "Melodies Joyeuses Creole", "number": 335 },
    { "id": 4, "title": "Reveillons Nous Francais", "number": 335 },
    { "id": 5, "title": "Reveillons Nous Creole", "number": 335 },
    { "id": 6, "title": "Reveillons Nous Chretiens", "number": 335 },
    { "id": 7, "title": "Haiti Chante avec Radio Lumiere", "number": 335 },
    { "id": 8, "title": "Echo Des Elus", "number": 335 },
    { "id": 9, "title": "L'ombre du Reveil", "number": 335 },
    { "id": 10, "title": "L'ombre du Reveil Creole", "number": 335 }
  ];

  List<Map<String, Object>> _foundSections = [];

  @override
  void initState() {
    _foundSections = List.from(_sections);
    super.initState();
  }

  @override
  void didChangeDependencies() {
    // print(_sections);
    super.didChangeDependencies();
  }

  void _filter(String enteredKeyword) {
    List<Map<String, Object>> results = [];

    if(enteredKeyword.isEmpty) {
     print("object");
    _sections.map((e) {
      print(e["title"].toString());
    });
      results = List.from(_sections);
    } else {
      results = _sections
          .where((section) => 
                section["title"]
                  .toString()
                  .toLowerCase()
                  .contains(enteredKeyword.toLowerCase())
      ).toList();
    }

    setState(() {
      _foundSections = List.from(results);
    });
  }

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.mainTitle),
        centerTitle: true, 
        backgroundColor: Colors.amber,
        elevation: 0.0,
        titleTextStyle: const TextStyle(
          color: Colors.white, 
          fontWeight: FontWeight.bold
          ), 
        ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            Container(
              margin:  EdgeInsets.only(
                top: screenWidth * 0.05, 
                left: screenWidth * 0.03,
                right: screenWidth * 0.03
                ),
              decoration: BoxDecoration(
                border: Border.all(
                  width: 1.0,
                  color: Colors.grey,
                  style: BorderStyle.solid
                )
              ),
              child: TextField(
                onChanged: (value) => _filter(value),
                decoration:  const InputDecoration(
                  labelText: "Recherche",
                  prefixIcon: Icon(Icons.search),
                ),
              ),
            ),
            const SizedBox(
              height: 20.0,
              ),
            Container(
              child: Expanded(
                child: _foundSections.isNotEmpty 
                    ? ListView.builder(
                      itemCount: _foundSections.length,
                      itemBuilder: (context, index) => Card(
                        key: ValueKey(_foundSections[index]["id"]),
                        color: const Color.fromARGB(10, 74, 165, 165),
                        child: Container(
                          margin: EdgeInsets.only(
                            left: screenWidth * 0.03,
                            right: screenWidth * 0.03,
                            ),
                          child: InkWell(
                            onTap: () {
                              Navigator.push(
                              context, 
                              MaterialPageRoute(
                                builder: (context) => SubPartPage(
                                  mainTitle: _foundSections[index]["title"].toString(),
                                  ),
                                  ),
                              );
                            },  
                            child: ListTile(
                              leading: Text(_foundSections[index]["title"].toString()),
                              trailing: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                Text("Chants"),
                                Text(_foundSections[index]["number"].toString())
                              ],),
                            ),
                          ),
                        ),
                      ) 
                )
                :  Center(
                  child: const Text(
                    "No Results",
                    style: TextStyle(
                      fontSize: 24.0,
                    ),
                  ),
                ),
              ),
            )],
        ),
      ),  
    );
  }
}