import 'package:flutter/material.dart';
import '../../currency/screens/currency_screen.dart';
import '../../task_manager/task_screen.dart';
import '../../unit_converter/screens/unit_converter_screen.dart';
import '../../world_clock/screens/world_clock_screen.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  void _open(BuildContext context, Widget screen) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => screen),
    );
  }

  @override
  Widget build(BuildContext context) {
    final tools = [
      {
        'title': 'Unit Converter',
        'icon': Icons.architecture_rounded,
        'screen': const UnitConverterScreen(),
      },
      {
        'title': 'Currency',
        'icon': Icons.currency_exchange_rounded,
        'screen': const CurrencyScreen(),
      },
      {
        'title': 'World Clock',
        'icon': Icons.language_rounded,
        'screen': const WorldClockScreen(),
      },
      {
        'title': 'Tasks',
        'icon': Icons.checklist_rounded,
        'screen': const TaskScreen(),
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Smart Utility Toolkit',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: GridView.builder(
          itemCount: tools.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
          ),
          itemBuilder: (context, index) {
            final tool = tools[index];
            return _ToolCard(
              title: tool['title'] as String,
              icon: tool['icon'] as IconData,
              onTap: () => _open(context, tool['screen'] as Widget),
            );
          },
        ),
      ),
    );
  }
}

// simple card for each tool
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
                    fontWeight: FontWeight.w600,
                  ),
            ),
          ],
        ),
      ),
    );
  }
}