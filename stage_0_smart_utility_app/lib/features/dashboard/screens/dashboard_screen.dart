import 'package:flutter/material.dart';
import '../../currency/screens/currency_screen.dart';
import '../../unit_converter/screens/unit_converter_screen.dart';
import '../../world_clock/screens/world_clock_screen.dart';

/// The central hub of the Smart Utility Toolkit.
/// 
/// This screen uses a responsive GridView to display available tools,
/// allowing for quick access and a clean, organized user experience.
class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Smart Toolkit',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: GridView.count(
          crossAxisCount: 2,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          children: [
            _ToolCard(
              title: 'Unit Converter',
              icon: Icons.architecture_rounded,
              onTap: () {
               Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const UnitConverterScreen(),
                  ),
                );
              },
            ),
            _ToolCard(
              title: 'Currency',
              icon: Icons.currency_exchange_rounded,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const CurrencyScreen()),
                );
              },
            ),
            _ToolCard(
              title: 'World Clock',
              icon: Icons.language_rounded,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const WorldClockScreen()),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

/// A reusable component representing a single utility tool.
class _ToolCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final VoidCallback onTap;

  const _ToolCard({
    required this.title,
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: 40,
              color: Theme.of(context).colorScheme.primary,
            ),
            const SizedBox(height: 12),
            Text(
              title,
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
          ],
        ),
      ),
    );
  }
}