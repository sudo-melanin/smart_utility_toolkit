import 'package:flutter/material.dart';

/// Manages unit conversion across different categories using a pivot-based approach.
/// 
/// All values are first normalized to a base unit (e.g., meters, kilograms),
/// then scaled to the target unit. This keeps the system simple and avoids
/// maintaining direct conversion pairs between every unit.
class UnitProvider extends ChangeNotifier {
  // Current conversion state
  double _inputValue = 0.0;
  double _convertedValue = 0.0;
  String _selectedCategory = 'Length';
  String _fromUnit = 'Meters';
  String _toUnit = 'Feet';

  // Public getters
  double get convertedValue => _convertedValue;
  String get fromUnit => _fromUnit;
  String get toUnit => _toUnit;
  String get selectedCategory => _selectedCategory;

  /// Conversion factors relative to a base (pivot) unit per category.
  /// Kept private to prevent accidental external mutation.
  final Map<String, Map<String, double>> _conversionFactorsByCategory = {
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

  List<String> get categories => _conversionFactorsByCategory.keys.toList();

  // Safe: _selectedCategory is always set via controlled setter
  List<String> get availableUnits =>
      _conversionFactorsByCategory[_selectedCategory]!.keys.toList();

  /// Handles user input.
  /// We default invalid input to 0.0 so the UI doesn't break while typing.
  void updateInput(String value) {
    _inputValue = double.tryParse(value) ?? 0.0;
    _recalculateConversion();
  }

  /// Updates the active category (e.g., Length → Weight).
  /// Falls back safely if a category has limited units.
  void setCategory(String category) {
    if (!_conversionFactorsByCategory.containsKey(category)) return;

    _selectedCategory = category;
    final units = _conversionFactorsByCategory[category]!.keys.toList();

    _fromUnit = units.first;
    _toUnit = units.length > 1 ? units[1] : units.first;

    _recalculateConversion();
  }

  void setFromUnit(String unit) {
    final conversionFactors =
        _conversionFactorsByCategory[_selectedCategory]!;

    // Ignore invalid unit selections
    if (!conversionFactors.containsKey(unit)) return;

    _fromUnit = unit;
    _recalculateConversion();
  }

  void setToUnit(String unit) {
    final conversionFactors =
        _conversionFactorsByCategory[_selectedCategory]!;

    // Ignore invalid unit selections
    if (!conversionFactors.containsKey(unit)) return;

    _toUnit = unit;
    _recalculateConversion();
  }

  /// Swaps the 'From' and 'To' units and triggers a recalculation.
  /// This is a high-value UX feature for quick toggle conversions.
  void swapUnits() {
    final temp = _fromUnit;
    _fromUnit = _toUnit;
    _toUnit = temp;
    _recalculateConversion();
  }

  /// Core conversion logic.
  /// Assumes linear conversions; non-linear cases (e.g., temperature)
  /// will need a separate handling strategy.
  void _recalculateConversion() {
    // Safe: category and units are always selected from known keys
    final conversionFactors =
        _conversionFactorsByCategory[_selectedCategory]!;

    // Normalize to base unit
    final factorFrom = conversionFactors[_fromUnit]!;
    final baseValue = _inputValue / factorFrom;

    // Scale to target unit
    final factorTo = conversionFactors[_toUnit]!;
    _convertedValue = baseValue * factorTo;

    notifyListeners();
  }
}