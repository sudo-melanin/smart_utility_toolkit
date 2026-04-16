import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:provider/provider.dart';
import 'package:smart_utility_app/features/unit_converter/provider/unit_provider.dart';
import 'core/app_theme.dart';
import 'features/currency/provider/currency_provider.dart';
import 'features/dashboard/screens/dashboard_screen.dart';
import 'features/task_manager/provider/task_provider.dart';
import 'features/world_clock/provider/clock_provider.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => UnitProvider()),
        ChangeNotifierProvider(create: (_) => CurrencyProvider()),
        ChangeNotifierProvider(create: (_) => ClockProvider()),
        ChangeNotifierProvider(create: (_) => TaskProvider()),
      ],
      child: const SmartUtilityApp(),
    ),
  );
}

class SmartUtilityApp extends StatelessWidget {
  const SmartUtilityApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Smart Utility Toolkit',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: const DashboardScreen()
    );
  }
}