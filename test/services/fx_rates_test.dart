import 'package:flutter_test/flutter_test.dart';

import 'package:fx/currency/currency_code.dart';
import 'package:fx/currency/currency_converter.dart';
import 'package:fx/data/settings.dart';
import 'package:fx/services/fx_rates.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  group('FxRates.parseJSON', () {
    late FxRates fxRates;

    setUp(() async {
      SharedPreferences.setMockInitialValues({});
      final prefs = await SharedPreferences.getInstance();
      fxRates = FxRates(
        apiUrl: 'https://example.com',
        settings: Settings(prefs),
        currencyConverter: CurrencyConverter(),
      );
    });

    test('parses valid currency codes', () {
      final result = fxRates.parseJSON('{"USD": 1.0, "EUR": 0.85}');

      expect(result.length, 2);
      expect(result[CurrencyCode.USD], 1.0);
      expect(result[CurrencyCode.EUR], 0.85);
    });

    test('skips invalid currency codes', () {
      final result =
          fxRates.parseJSON('{"USD": 1.0, "INVALID": 9.99, "GBP": 0.73}');

      expect(result.length, 2);
      expect(result[CurrencyCode.USD], 1.0);
      expect(result[CurrencyCode.GBP], 0.73);
      expect(result.keys, isNot(contains('INVALID')));
    });

    test('returns empty map when all codes are invalid', () {
      final result = fxRates.parseJSON('{"FOO": 1.0, "BAR": 2.0}');

      expect(result, isEmpty);
    });

    test('returns empty map for empty JSON object', () {
      final result = fxRates.parseJSON('{}');

      expect(result, isEmpty);
    });
  });
}
