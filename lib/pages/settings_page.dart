import 'package:chant_esperance/pages/about_page.dart';
import 'package:chant_esperance/states/global_state_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({Key? key}) : super(key: key);

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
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
        child: Column(
          children: [
            _settingItem(
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const Text("Theme"),
                  Switch(
                    value: state.darkTheme,
                    onChanged: (value) {
                      state.darkTheme = value;
                    },
                  )
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.only(top: 20.0, bottom: 25.0),
              decoration: const BoxDecoration(
                  border: Border(
                      bottom: BorderSide(
                          color: Color.fromARGB(255, 226, 221, 221),
                          width: 1.0))),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const Text("Taille Ecriture"),
                  Text('${state.customFontSize.round()}'),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.only(top: 10.0, bottom: 15.0),
              decoration: const BoxDecoration(
                  border: Border(
                      bottom: BorderSide(
                          color: Color.fromARGB(255, 226, 221, 221),
                          width: 1.0))),
              child: Slider(
                  min: 8.0,
                  max: 25.0,
                  activeColor: Colors.blueGrey,
                  inactiveColor: Colors.blueGrey,
                  value: state.customFontSize,
                  divisions: 10,
                  label: '${state.customFontSize.round()}',
                  onChanged: (value) {
                    state.customFontSize = value;
                  }),
            ),
            Container(
              padding: const EdgeInsets.only(top: 20.0, bottom: 25.0),
              decoration: const BoxDecoration(
                  border: Border(
                      bottom: BorderSide(
                          color: Color.fromARGB(255, 226, 221, 221),
                          width: 1.0))),
              child: InkWell(
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const AboutPage(),
                  ),
                ),
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text("À propos"),
                    Icon(Icons.arrow_forward),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _settingItem(Widget widget) {
    return Container(
        decoration: const BoxDecoration(
            border: Border(
                bottom: BorderSide(
                    color: Color.fromARGB(255, 226, 221, 221), width: 1.0))),
        child: widget);
  }
}
