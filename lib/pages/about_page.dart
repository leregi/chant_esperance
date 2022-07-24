import 'package:flutter/material.dart';

class AboutPage extends StatefulWidget {
  const AboutPage({Key? key}) : super(key: key);

  @override
  State<AboutPage> createState() => _AboutPageState();
}

class _AboutPageState extends State<AboutPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("À propos"),
        centerTitle: true,
        backgroundColor: Colors.blueGrey,
        elevation: 0.0,
      ),
      body: Column(children: const <Widget>[
      Padding(
        padding: EdgeInsets.all(25.0),
        child: Center(
          child: Text(
          """Ce recueil de chants appartient à l'UEBH et à La Presse Evangélique en Haïti qui est représentée par le Dr. Edner JEANTY.  Ce recueil de chants comporte 12 sections avec des chants en français (partie 1) et en créole haïtien (partie 2).  Chaque partie d'une section commence par le numéro 1.  Certaines sections n'ont que la partie 1.  Chaque section a une bande de couleur unique dans le recueil de chants en papier.""",
          textAlign: TextAlign.justify,
          style: TextStyle(
            fontSize: 20.0
          ),
          ),),
      )
    ],),);
  }
}