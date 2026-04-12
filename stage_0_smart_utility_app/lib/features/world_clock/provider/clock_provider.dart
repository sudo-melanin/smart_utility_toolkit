import 'dart:async';
import 'package:flutter/material.dart';

// handles global clock state for the app
// keeps everything based on UTC so offsets are easier to manage
class ClockProvider extends ChangeNotifier {
  Timer? _ticker;
  DateTime _currentTime = DateTime.now().toUtc();

  DateTime get utcTime => _currentTime;

  ClockProvider() {
    _startClock();
  }

  void _startClock() {
    // set initial time immediately
    _currentTime = DateTime.now().toUtc();

    // tick every second to keep UI updated
    _ticker = Timer.periodic(const Duration(seconds: 1), (_) {
      _refreshTime();
    });
  }

  void _refreshTime() {
    _currentTime = DateTime.now().toUtc();
    notifyListeners();
  }

  // returns time adjusted by a given offset
  // DST is not handled here (kept simple for now)
  DateTime getTimeForOffset(int hoursOffset) {
    return _currentTime.add(Duration(hours: hoursOffset));
  }

  @override
  void dispose() {
    // stop timer when provider is removed
    _ticker?.cancel();
    super.dispose();
  }
}