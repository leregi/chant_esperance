// ignore_for_file: avoid_unnecessary_containers, deprecated_member_use

import 'package:chant_esperance/pages/about_page.dart';
import 'package:chant_esperance/states/global_state_provider.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({Key? key}) : super(key: key);

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  String toLaunchTwitter = 'https://twitter.com/uebhhaiti';
  String toLaunchFacebook = 'https://www.facebook.com/uebh.mission';
  String toLaunchWebSite = 'http://uebh.org/';
  // final Uri toLaunch =
  //       Uri(scheme: 'https', host: 'twitter.com', path: '/uebhhaiti');
  bool _isSwitched = false;
  double _value = 14.0;

  void toggleSwitch(bool value) {
    if (_isSwitched == false) {
      setState(() {
        _isSwitched = true;
      });
    } else {
      setState(() {
        _isSwitched = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = Provider.of<GlobalStateProvider>(context);
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    return Scaffold(
      appBar: AppBar(
        title: const Text("Reglages"),
        centerTitle: true,
        backgroundColor: Colors.blueGrey,
        elevation: 0.0,
        titleTextStyle:
            const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
      ),
      body: Container(
        height: screenHeight,
        margin: EdgeInsets.only(
            top: screenWidth * 0.05,
            left: screenWidth * 0.03,
            right: screenWidth * 0.03),
        child: Stack(
          children: [
            Positioned(child: Column(children: [
              settingItem(
               Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const Text("Theme"),
                  Switch(
                    value: _isSwitched,
                    onChanged: (_isSwitched) {
                      state.darkTheme = _isSwitched;
                      toggleSwitch(_isSwitched);
                      // if (_isSwitched == false) {
                      //   setState(() {
                      //     _isSwitched = true;
                      //   });
                      //   themeChange.darkTheme = _isSwitched;
                      // } else {
                      //   setState(() {
                      //     _isSwitched = false;
                      //   });
                      //   themeChange.darkTheme = _isSwitched;
                      // }
                    },
                  )
                ],
              ),
            ),
            Container(
              // margin: const EdgeInsets.only(top: 10.0),
              padding: const EdgeInsets.only(top: 20.0, bottom: 25.0),
              // ignore: prefer_const_constructors
              decoration: BoxDecoration(
                  border: const Border(
                      bottom: BorderSide(
                          color: Color.fromARGB(255, 226, 221, 221),
                          width: 1.0))),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const Text("Taille Ecriture"),
                  Text('${_value.round()}'),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.only(top: 10.0, bottom: 15.0),
              // ignore: prefer_const_constructors
              decoration: BoxDecoration(
                  border: const Border(
                      bottom: BorderSide(
                          color: Color.fromARGB(255, 226, 221, 221),
                          width: 1.0))),
              child: Slider(
                  min: 0.0,
                  max: 25.0,
                  value: state.customFontSize,
                  divisions: 10,
                  label: '${_value.round()}',
                  onChanged: (value) {
                    state.customFontSize = value;
                    setState(() {
                      _value = value;
                    });
                  }),
            ),
            Container(
              padding: const EdgeInsets.only(top: 20.0, bottom: 25.0),
              // ignore: prefer_const_constructors
              decoration: BoxDecoration(
                  border: const Border(
                      bottom: BorderSide(
                          color: Color.fromARGB(255, 226, 221, 221),
                          width: 1.0))),
              child: InkWell(
                onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context)=> const AboutPage(),),) ,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: const [
                    Text("À propos"),
                    Icon(Icons.arrow_forward)
                  ],
                ),
              ),
            ),
            ],)),
            Positioned(
              child: Align(
                alignment: FractionalOffset.bottomCenter,
                child: Container(
                  margin: const EdgeInsets.only(bottom: 100.0, left: 10.0, right: 10.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children:  [
                      iconButton(
                        toLaunchWebSite,
                        FontAwesomeIcons.globe,
                        ),
                        InkWell(
                          onTap: () async {
                            String email = "info@uebh.org";
                            String subject = "....";
                            // String body = "....";
                            
                            String? encodeQueryParameters(Map<String, String> params) {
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

                          if(await canLaunch(emailUri.toString())) {
                            await launch(emailUri.toString());
                          } else {
                            throw 'No Email app';
                          }

                          },
                          child: const FaIcon(
                            FontAwesomeIcons.envelope,
                            color: Colors.blue,
                            size: 50.0,
                            ),
                        ),
                         iconButton(toLaunchTwitter, FontAwesomeIcons.twitter),
                      
                        iconButton(
                          toLaunchFacebook,
                        FontAwesomeIcons.facebook,
                        ),
                    ],
                  ),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }


  Widget settingItem(Widget widget){
    return  Container(
              // ignore: prefer_const_constructors
              decoration: BoxDecoration(
                  border: const Border(
                      bottom: BorderSide(
                          color: Color.fromARGB(255, 226, 221, 221),
                          width: 1.0))),
              child: widget
            );
  }

  Widget iconButton(String url, IconData iconData) {
    return InkWell(
      onTap: () async{
        
        if(await canLaunch(url)) {
          await launch(
            url,
            );
        } else {
          throw("could not  launch $url");
        }
      },
      child:  FaIcon(
                iconData,
                color: Colors.blue,
                size: 50.0,
                ),
    );
  }
}
