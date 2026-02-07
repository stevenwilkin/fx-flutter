import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:fx/currency/currency_code.dart';
import 'package:fx/data/settings.dart';

void main() {
  group('Settings', () {
    late Settings settings;

    setUp(() async {
      SharedPreferences.setMockInitialValues({});
      final prefs = await SharedPreferences.getInstance();
      settings = Settings(prefs);
    });

    test('getCurrencyCodes returns empty list initially', () {
      expect(settings.getCurrencyCodes(), isEmpty);
    });

    test('addCurrencyCode adds a currency code', () async {
      await settings.addCurrencyCode(CurrencyCode.USD);

      final codes = settings.getCurrencyCodes();
      expect(codes, contains(CurrencyCode.USD));
      expect(codes.length, 1);
    });

    test('addCurrencyCode does not add duplicates', () async {
      await settings.addCurrencyCode(CurrencyCode.USD);
      await settings.addCurrencyCode(CurrencyCode.USD);

      final codes = settings.getCurrencyCodes();
      expect(codes.length, 1);
    });

    test('addCurrencyCode can add multiple different codes', () async {
      await settings.addCurrencyCode(CurrencyCode.USD);
      await settings.addCurrencyCode(CurrencyCode.EUR);
      await settings.addCurrencyCode(CurrencyCode.GBP);

      final codes = settings.getCurrencyCodes();
      expect(codes.length, 3);
      expect(codes, contains(CurrencyCode.USD));
      expect(codes, contains(CurrencyCode.EUR));
      expect(codes, contains(CurrencyCode.GBP));
    });

    test('removeCurrencyCode removes a currency code', () async {
      await settings.addCurrencyCode(CurrencyCode.USD);
      await settings.addCurrencyCode(CurrencyCode.EUR);

      await settings.removeCurrencyCode(CurrencyCode.USD);

      final codes = settings.getCurrencyCodes();
      expect(codes.length, 1);
      expect(codes, contains(CurrencyCode.EUR));
      expect(codes, isNot(contains(CurrencyCode.USD)));
    });

    test('removeCurrencyCode does nothing if code not present', () async {
      await settings.addCurrencyCode(CurrencyCode.USD);

      await settings.removeCurrencyCode(CurrencyCode.EUR);

      final codes = settings.getCurrencyCodes();
      expect(codes.length, 1);
      expect(codes, contains(CurrencyCode.USD));
    });

    test('currency codes persist across Settings instances', () async {
      await settings.addCurrencyCode(CurrencyCode.USD);
      await settings.addCurrencyCode(CurrencyCode.EUR);

      final prefs = await SharedPreferences.getInstance();
      final newSettings = Settings(prefs);

      final codes = newSettings.getCurrencyCodes();
      expect(codes.length, 2);
      expect(codes, contains(CurrencyCode.USD));
      expect(codes, contains(CurrencyCode.EUR));
    });

    test('notifyListeners is called when adding a currency code', () async {
      var notified = false;
      settings.addListener(() => notified = true);

      await settings.addCurrencyCode(CurrencyCode.USD);

      expect(notified, isTrue);
    });

    test('notifyListeners is not called when adding a duplicate', () async {
      await settings.addCurrencyCode(CurrencyCode.USD);

      var notified = false;
      settings.addListener(() => notified = true);

      await settings.addCurrencyCode(CurrencyCode.USD);

      expect(notified, isFalse);
    });

    test('notifyListeners is called when removing a currency code', () async {
      await settings.addCurrencyCode(CurrencyCode.USD);

      var notified = false;
      settings.addListener(() => notified = true);

      await settings.removeCurrencyCode(CurrencyCode.USD);

      expect(notified, isTrue);
    });

    test('notifyListeners is not called when removing a code not present', () async {
      var notified = false;
      settings.addListener(() => notified = true);

      await settings.removeCurrencyCode(CurrencyCode.USD);

      expect(notified, isFalse);
    });
  });
}
