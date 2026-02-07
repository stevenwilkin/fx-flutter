import 'currency_code.dart';

class CurrencyConverter {
  Map<CurrencyCode, double>? rates;
  CurrencyCode? inputCurrency;
  double? inputQuantity;

  void setRates(Map<CurrencyCode, double> rates) {
    this.rates = rates;
  }

  void setInput(CurrencyCode code, double quantity) {
    inputCurrency = code;
    inputQuantity = quantity;
  }

  double valueIn(CurrencyCode code) {
    return 1;
  }
}
