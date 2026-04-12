import 'package:flutter/material.dart';
import 'core/app_theme.dart';

/// The entry point of the application.
void main() {
  // Ensure Flutter bindings are initialized before the app starts
  WidgetsFlutterBinding.ensureInitialized();
  
  runApp(const SmartUtilityApp());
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
      home: const Scaffold(
        body: Center(
          child: Text('Smart Utility Toolkit Coming Soon'),
        ),
      ),
    );
  }
}