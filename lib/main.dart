import 'dart:async';

import 'package:flutter/material.dart';
import 'package:fx/currency/currency_converter.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'data/settings.dart';
import 'screens/home_screen.dart';
import 'services/fx_rates.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final prefs = await SharedPreferences.getInstance();
  final settings = Settings(prefs);
  final currencyConverter = CurrencyConverter();
  const apiUrl = String.fromEnvironment('API_URL');

  final fxRates = FxRates(
    apiUrl: apiUrl,
    settings: settings,
    currencyConverter: currencyConverter,
  );

  Timer.periodic(const Duration(minutes: 1), (_) => fxRates.update());

  runApp(MainApp(settings: settings, currencyConverter: currencyConverter));
}

class MainApp extends StatelessWidget {
  final Settings settings;
  final CurrencyConverter currencyConverter;

  const MainApp({
    super.key,
    required this.settings,
    required this.currencyConverter,
  });

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider.value(value: settings),
        Provider.value(value: currencyConverter),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home: const HomeScreen(),
      ),
    );
  }
}
