import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'screens/classic_mode_screen.dart';
import 'theme/smash_theme.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.landscapeLeft,
    DeviceOrientation.landscapeRight,
  ]).then((_) {
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
    runApp(const SmashClassicApp());
  });
}

class SmashClassicApp extends StatelessWidget {
  const SmashClassicApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SSBU Classic Mode',
      debugShowCheckedModeBanner: false,
      theme: SmashTheme.darkTheme,
      home: const ClassicModeScreen(),
    );
  }
}
