import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../currency/currency_code.dart';

class Settings extends ChangeNotifier {
  static const String _currencyCodesKey = 'currency_codes';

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
}
