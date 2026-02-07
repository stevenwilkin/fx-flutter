import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'data/settings.dart';
import 'screens/home_screen.dart';

void main() async {
  const apiUrl = String.fromEnvironment('API_URL');
  WidgetsFlutterBinding.ensureInitialized();
  final prefs = await SharedPreferences.getInstance();
  runApp(MainApp(settings: Settings(prefs)));
}

class MainApp extends StatelessWidget {
  final Settings settings;

  const MainApp({super.key, required this.settings});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider.value(
      value: settings,
      child: MaterialApp(
        home: const HomeScreen(),
      ),
    );
  }
}
