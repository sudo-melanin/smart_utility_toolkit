import 'dart:async';
import 'package:flutter/material.dart';

/// Manages global time state using a unified ticker.
/// 
/// This provider follows the project's standardized 'Logic Separation' pattern.
/// All time-zone calculations are performed relative to UTC to ensure 
/// consistency across different global hubs.
class ClockProvider extends ChangeNotifier {
  Timer? _ticker;
  DateTime _currentTime = DateTime.now().toUtc();

  // Public Getter for the normalized UTC time
  DateTime get utcTime => _currentTime;

  ClockProvider() {
    _initializeClock();
  }

  /// Sets up the initial state and starts the global ticker.
  void _initializeClock() {
    // Initial sync to prevent UI lag on first load
    _currentTime = DateTime.now().toUtc();
    
    // We update every second to keep the digital display 'live'
    _ticker = Timer.periodic(const Duration(seconds: 1), (_) {
      _updateSystemTime();
    });
  }

  /// Centralized state update method. 
  /// Aligns with the recalculation patterns used in Unit/Currency modules.
  void _updateSystemTime() {
    _currentTime = DateTime.now().toUtc();
    notifyListeners();
  }

  /// Calculates local time for a specific zone based on its UTC offset.
  /// 
  /// Note: DST (Daylight Savings) handling is intentionally excluded 
  /// for this version to prioritize core functionality and stability.
  DateTime getTimeForOffset(int hoursOffset) {
    return _currentTime.add(Duration(hours: hoursOffset));
  }

  @override
  void dispose() {
    // Defensive disposal to prevent memory leaks in the background
    _ticker?.cancel();
    _ticker = null;
    super.dispose();
  }
}