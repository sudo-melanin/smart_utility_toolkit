import 'package:flutter/material.dart';

/// Handles currency conversion using a USD pivot system.
///
/// Design principle:
/// - Normalize all values to USD
/// - Convert from USD to target currency
/// - Keeps conversion logic deterministic and scalable
class CurrencyProvider extends ChangeNotifier {
  double _inputValue = 0.0;
  double _convertedValue = 0.0;

  String _fromCurrency = 'USD';
  String _toCurrency = 'NGN';

  double get convertedValue => _convertedValue;
  String get fromCurrency => _fromCurrency;
  String get toCurrency => _toCurrency;

  final Map<String, double> _rates = {
    'USD': 1.0,
    'NGN': 1650.0,
    'EUR': 0.92,
    'GBP': 0.78,
    'CAD': 1.35,
  };

  List<String> get availableCurrencies => _rates.keys.toList();

  void updateAmount(String value) {
    _inputValue = double.tryParse(value) ?? 0.0;
    _calculate();
  }

  void setFromCurrency(String code) {
    if (!_rates.containsKey(code)) return;

    _fromCurrency = code;
    _calculate();
  }

  void setToCurrency(String code) {
    if (!_rates.containsKey(code)) return;

    _toCurrency = code;
    _calculate();
  }

  void swapCurrencies() {
    final temp = _fromCurrency;
    _fromCurrency = _toCurrency;
    _toCurrency = temp;

    _calculate();
  }

  void reset() {
    _inputValue = 0.0;
    _convertedValue = 0.0;

    notifyListeners();
  }

  /// Core conversion flow:
  /// input → USD → target currency
  void _calculate() {
    if (_inputValue <= 0) {
      _convertedValue = 0.0;
      notifyListeners();
      return;
    }

    final fromRate = _rates[_fromCurrency]!;
    final toRate = _rates[_toCurrency]!;

    final usdValue = _inputValue / fromRate;
    _convertedValue = usdValue * toRate;

    notifyListeners();
  }

  /// UI-safe formatted output
  /// - removes decimals for whole numbers
  /// - keeps 2dp for financial precision
  String get formattedValue {
    if (_convertedValue <= 0) return '0';

    return _convertedValue % 1 == 0
        ? _convertedValue.toStringAsFixed(0)
        : _convertedValue.toStringAsFixed(2);
  }
}