import 'package:flutter_test/flutter_test.dart';

import 'package:fx/currency/currency_code.dart';
import 'package:fx/currency/currency_converter.dart';

void main() {
  group('CurrencyConverter', () {
    late CurrencyConverter converter;

    setUp(() {
      converter = CurrencyConverter();
      converter.setRates({
        CurrencyCode.USD: 1.0,
        CurrencyCode.EUR: 0.85,
        CurrencyCode.GBP: 0.73,
      });
    });

    test('valueIn converts to a currency with a known rate', () {
      converter.setInput(CurrencyCode.USD, 100);

      expect(converter.valueIn(CurrencyCode.EUR), 85.0);
    });

    test('valueIn returns the same quantity for the input currency', () {
      converter.setInput(CurrencyCode.USD, 100);

      expect(converter.valueIn(CurrencyCode.USD), 100.0);
    });

    test('valueIn converts between two non-base currencies', () {
      converter.setInput(CurrencyCode.EUR, 100);

      final result = converter.valueIn(CurrencyCode.GBP);
      expect(result, closeTo(85.88, 0.01));
    });

    test('valueIn returns 0 when the target currency has no rate', () {
      converter.setInput(CurrencyCode.USD, 100);

      expect(converter.valueIn(CurrencyCode.JPY), 0);
    });

    test('valueIn returns 0 when the input currency has no rate', () {
      converter.setInput(CurrencyCode.JPY, 100);

      expect(converter.valueIn(CurrencyCode.USD), 0);
    });
  });
}
