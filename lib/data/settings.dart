import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../currency/currency_code.dart';

class Settings extends ChangeNotifier {
  static const String _currencyCodesKey = 'currency_codes';
  static const String _fxRatesKey = 'fx_rates';
  static const String _inputCurrencyKey = 'input_currency';
  static const String _inputQuantityKey = 'input_quantity';

  final SharedPreferences _prefs;

  Settings(this._prefs);

  List<CurrencyCode> getCurrencyCodes() {
    final codes = _prefs.getStringList(_currencyCodesKey) ?? [];
    return codes
        .map((code) => CurrencyCode.values.firstWhere(
              (c) => c.name == code,
              orElse: () => throw ArgumentError('Unknown currency code: $code'),
            ))
        .toList();
  }

  Future<void> addCurrencyCode(CurrencyCode code) async {
    final codes = _prefs.getStringList(_currencyCodesKey) ?? [];
    if (!codes.contains(code.name)) {
      codes.add(code.name);
      await _prefs.setStringList(_currencyCodesKey, codes);
      notifyListeners();
    }
  }

  Future<void> removeCurrencyCode(CurrencyCode code) async {
    final codes = _prefs.getStringList(_currencyCodesKey) ?? [];
    if (codes.remove(code.name)) {
      await _prefs.setStringList(_currencyCodesKey, codes);
      notifyListeners();
    }
  }

  String? getFxRates() {
    return _prefs.getString(_fxRatesKey);
  }

  Future<void> setFxRates(String ratesJson) async {
    await _prefs.setString(_fxRatesKey, ratesJson);
    notifyListeners();
  }

  CurrencyCode? getInputCurrency() {
    final name = _prefs.getString(_inputCurrencyKey);
    if (name == null) return null;
    return CurrencyCode.values.byName(name);
  }

  Future<void> setInputCurrency(CurrencyCode code) async {
    await _prefs.setString(_inputCurrencyKey, code.name);
  }

  double? getInputQuantity() {
    return _prefs.getDouble(_inputQuantityKey);
  }

  Future<void> setInputQuantity(double quantity) async {
    await _prefs.setDouble(_inputQuantityKey, quantity);
    notifyListeners();
  }
}
