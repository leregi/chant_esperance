import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:url_launcher/url_launcher.dart';

class AboutPage extends StatefulWidget {
  const AboutPage({Key? key}) : super(key: key);

  @override
  State<AboutPage> createState() => _AboutPageState();
}

class _AboutPageState extends State<AboutPage> {
  final String toLaunchTwitter = 'https://twitter.com/uebhhaiti';
  final String toLaunchFacebook = 'https://www.facebook.com/uebh.mission';
  final String toLaunchWebSite = 'http://uebh.org/';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("À propos"),
        centerTitle: true,
        backgroundColor: Colors.blueGrey,
        elevation: 0.0,
      ),
      body: Stack(children: [
        const Positioned(
          child: Column(
            children: <Widget>[
              Padding(
                padding: EdgeInsets.all(25.0),
                child: Center(
                  child: Text(
                    "Ce recueil de chants appartient à l'UEBH et à La Presse Evangélique en Haïti qui est représentée par le Dr. Edner JEANTY.  Ce recueil de chants comporte 12 sections avec des chants en français (partie 1) et en créole haïtien (partie 2).  Chaque partie d'une section commence par le numéro 1.  Certaines sections n'ont que la partie 1.  Chaque section a une bande de couleur unique dans le recueil de chants en papier.",
                    textAlign: TextAlign.justify,
                    style: TextStyle(fontSize: 20.0),
                  ),
                ),
              )
            ],
          ),
        ),
        Positioned(
          child: Align(
            alignment: FractionalOffset.bottomCenter,
            child: Container(
              margin: const EdgeInsets.only(
                  bottom: 100.0, left: 20.0, right: 20.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _iconButton(
                    toLaunchWebSite,
                    FontAwesomeIcons.globe,
                  ),
                  InkWell(
                    onTap: () async {
                      String email = "info@uebh.org";
                      String subject = "....";

                      String encodeQueryParameters(
                          Map<String, String> params) {
                        return params.entries
                            .map((MapEntry<String, String> e) =>
                                '${Uri.encodeComponent(e.key)}=${Uri.encodeComponent(e.value)}')
                            .join('&');
                      }

                      final Uri emailUri = Uri(
                        scheme: 'mailto',
                        path: email,
                        query: encodeQueryParameters(<String, String>{
                          'subject': subject,
                        }),
                      );

                      if (await canLaunchUrl(emailUri)) {
                        await launchUrl(emailUri);
                      }
                    },
                    child: const FaIcon(
                      FontAwesomeIcons.envelope,
                      color: Colors.blue,
                      size: 35.0,
                    ),
                  ),
                  _iconButton(
                      toLaunchTwitter, FontAwesomeIcons.twitter),
                  _iconButton(
                    toLaunchFacebook,
                    FontAwesomeIcons.facebook,
                  ),
                ],
              ),
            ),
          ),
        )
      ]),
    );
  }

  Widget _iconButton(String url, IconData iconData) {
    return InkWell(
      onTap: () async {
        final uri = Uri.parse(url);
        if (await canLaunchUrl(uri)) {
          await launchUrl(uri);
        }
      },
      child: FaIcon(
        iconData,
        color: Colors.blue,
        size: 35.0,
      ),
    );
  }
}
