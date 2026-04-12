import 'package:flutter/material.dart';

/// Business logic for currency conversion using a USD-pivot architecture.
/// 
/// We normalize all inputs to USD before scaling to the target currency.
/// This ensures a single source of truth for exchange rates.
class CurrencyProvider extends ChangeNotifier {
  double _inputValue = 0.0;
  double _convertedValue = 0.0;
  String _fromCurrency = 'USD';
  String _toCurrency = 'NGN';

  double get convertedValue => _convertedValue;
  String get fromCurrency => _fromCurrency;
  String get toCurrency => _toCurrency;

  /// Reference rates for the current implementation (Pivot: 1 USD).
  final Map<String, double> _rates = {
    'USD': 1.0,
    'NGN': 1650.0,
    'EUR': 0.92,
    'GBP': 0.78,
    'CAD': 1.35,
  };

  List<String> get availableCurrencies => _rates.keys.toList();

  /// Processes user input and triggers calculation.
  void updateAmount(String value) {
    _inputValue = double.tryParse(value) ?? 0.0;
    _recalculate();
  }

  void setFromCurrency(String code) {
    if (!_rates.containsKey(code)) return;
    _fromCurrency = code;
    _recalculate();
  }

  void setToCurrency(String code) {
    if (!_rates.containsKey(code)) return;
    _toCurrency = code;
    _recalculate();
  }

  /// Toggles the selected currency pair.
  void swapCurrencies() {
    final temp = _fromCurrency;
    _fromCurrency = _toCurrency;
    _toCurrency = temp;
    _recalculate();
  }

  /// Core conversion logic.
  void _recalculate() {
    final double rateFrom = _rates[_fromCurrency]!;
    final double rateTo = _rates[_toCurrency]!;

    final double amountInUsd = _inputValue / rateFrom;
    _convertedValue = amountInUsd * rateTo;

    notifyListeners();
  }
}