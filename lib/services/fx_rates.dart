import 'dart:convert';

import 'package:fx/currency/currency_code.dart';
import 'package:fx/currency/currency_converter.dart';
import 'package:http/http.dart' as http;

import '../data/settings.dart';

class FxRates {
  final String apiUrl;
  final Settings settings;
  final CurrencyConverter currencyConverter;

  FxRates({
    required this.apiUrl,
    required this.settings,
    required this.currencyConverter,
  }) {
    final json = settings.getFxRates();
    if (json != null) {
      final rates = parseJSON(json);
      currencyConverter.setRates(rates);
    }

    update();
  }

  Map<CurrencyCode, double> parseJSON(String json) {
    final Map<String, dynamic> decoded = jsonDecode(json);
    final validNames = CurrencyCode.values.map((c) => c.name).toSet();
    return Map.fromEntries(
      decoded.entries
          .where((e) => validNames.contains(e.key))
          .map((e) => MapEntry(
                CurrencyCode.values.byName(e.key),
                (e.value as num).toDouble(),
              )),
    );
  }

  Future<String> get() async {
    final response = await http.get(Uri.parse(apiUrl));
    return response.body;
  }

  void update() {
    get().then((String json) {
      final rates = parseJSON(json);
      currencyConverter.setRates(rates);
      settings.setFxRates(json);
    });
  }
}
