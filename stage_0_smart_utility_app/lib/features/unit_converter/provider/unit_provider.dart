import 'package:flutter/material.dart';

// Handles unit conversion using a pivot-based system.
// All values are normalized to a base unit before conversion.
class UnitProvider extends ChangeNotifier {
  double _inputValue = 0.0;
  double _convertedValue = 0.0;

  String _selectedCategory = 'Length';
  String _fromUnit = 'Meters';
  String _toUnit = 'Feet';

  double get convertedValue => _convertedValue;
  String get fromUnit => _fromUnit;
  String get toUnit => _toUnit;
  String get selectedCategory => _selectedCategory;

  // conversion rates relative to base unit
  final Map<String, Map<String, double>> _conversionTable = {
    'Length': {
      'Meters': 1.0,
      'Kilometers': 0.001,
      'Centimeters': 100.0,
      'Miles': 0.000621371,
      'Feet': 3.28084,
      'Inches': 39.3701,
    },
    'Weight': {
      'Kilograms': 1.0,
      'Grams': 1000.0,
      'Pounds': 2.20462,
      'Ounces': 35.274,
    },
  };

  List<String> get categories => _conversionTable.keys.toList();

  List<String> get availableUnits =>
      _conversionTable[_selectedCategory]!.keys.toList();

  void updateInput(String value) {
    _inputValue = double.tryParse(value) ?? 0.0;
    _calculate();
  }

  void setCategory(String category) {
    if (!_conversionTable.containsKey(category)) return;

    _selectedCategory = category;

    final units = _conversionTable[category]!.keys.toList();
    _fromUnit = units.first;
    _toUnit = units.length > 1 ? units[1] : units.first;

    _calculate();
  }

  void setFromUnit(String unit) {
    final table = _conversionTable[_selectedCategory]!;

    if (!table.containsKey(unit)) return;

    _fromUnit = unit;
    _calculate();
  }

  void setToUnit(String unit) {
    final table = _conversionTable[_selectedCategory]!;

    if (!table.containsKey(unit)) return;

    _toUnit = unit;
    _calculate();
  }

  void swapUnits() {
    final temp = _fromUnit;
    _fromUnit = _toUnit;
    _toUnit = temp;

    _calculate();
  }

  // core conversion logic:
  // input → base unit → target unit
  void _calculate() {
    if (_inputValue <= 0) {
      _convertedValue = 0.0;
      notifyListeners();
      return;
    }

    final table = _conversionTable[_selectedCategory]!;

    final fromFactor = table[_fromUnit]!;
    final toFactor = table[_toUnit]!;

    final baseValue = _inputValue / fromFactor;
    _convertedValue = baseValue * toFactor;

    notifyListeners();
  }

  // reset state when user returns to screen
  void reset() {
    _inputValue = 0.0;
    _convertedValue = 0.0;
    notifyListeners();
  }

  // formatted output for UI display
  String get formattedResult {
    if (_convertedValue <= 0) return '0';

    return _convertedValue % 1 == 0
        ? _convertedValue.toStringAsFixed(0)
        : _convertedValue.toStringAsFixed(4);
  }
}