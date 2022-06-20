import 'package:chant_esperance/pages/nav_screen.dart';
import 'package:chant_esperance/states/global_state_provider.dart';
import 'package:chant_esperance/states/song_state_provider.dart';
import 'package:chant_esperance/utils/styles.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

// class ChantDesperance extends StatelessWidget {
//   const ChantDesperance({Key? key}) : super(key: key);

//   @override
//   Widget build(BuildContext context) {

//   }
// }
// class ChantDesperance extends StatefulWidget {
//   const ChantDesperance({Key? key}) : super(key: key);

//   @override
//   State<ChantDesperance> createState() => _ChantDesperanceState();
// }

class ChantDesperance extends StatelessWidget {
  const ChantDesperance({Key? key}) : super(key: key);
  // GlobalStateProvider globalState = GlobalStateProvider();
  // @override
  // void initState() {
  //   super.initState();
  //   getCurrentAppTheme();
  // }

  // void getCurrentAppTheme() async {
  //   globalState.darkThemePreference.getTheme();
  // }

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider.value(value: GlobalStateProvider()),
        ChangeNotifierProvider.value(value: SongStateProvider()),
      ],
      child: Consumer<GlobalStateProvider>(builder: (ctx, state, _) {
        return MaterialApp(
          title: 'Chant Esperance',
          theme: Styles.themeData(state.darkTheme, context),
          home: const NavScreen(),
        );
      }),
    );
  }
}
