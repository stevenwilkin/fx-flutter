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
    if (rates == null || inputCurrency == null || inputQuantity == null) {
      return 0;
    }
    final inputRate = rates![inputCurrency!];
    final targetRate = rates![code];
    if (inputRate == null || targetRate == null) {
      return 0;
    }
    return inputQuantity! * targetRate / inputRate;
  }
}
