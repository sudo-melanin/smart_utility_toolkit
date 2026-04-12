import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:smart_utility_app/features/unit_converter/provider/unit_provider.dart';
import 'core/app_theme.dart';
import 'features/currency/provider/currency_provider.dart';
import 'features/dashboard/screens/dashboard_screen.dart';
import 'features/world_clock/provider/clock_provider.dart';

/// The entry point of the application.
void main() {
  // Ensure Flutter bindings are initialized before the app starts
  WidgetsFlutterBinding.ensureInitialized();
  
  runApp(MultiProvider
    (providers: [
      ChangeNotifierProvider(create: (_) => UnitProvider()),
      ChangeNotifierProvider(create: (_) => CurrencyProvider()),
      ChangeNotifierProvider(create: (_) => ClockProvider()),
    ],
    child: const SmartUtilityApp()
    ),
  );
}

/// SmartUtilityApp is the root widget of the application.
/// 
/// This widget sets up the global configuration such as the theme,
/// navigation routes, and the initial screen.
class SmartUtilityApp extends StatelessWidget {
  const SmartUtilityApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Smart Utility Toolkit',
      // Disabling the debug banner for a professional look
      debugShowCheckedModeBanner: false,
      
      // Injecting our custom Indigo 'Modern Engineering' theme
      theme: AppTheme.lightTheme,
      
      // Temporary home screen until we build the Dashboard
      home: const DashboardScreen()
    );
  }
}