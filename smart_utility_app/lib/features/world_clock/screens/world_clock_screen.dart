import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../provider/clock_provider.dart';

class WorldClockScreen extends StatelessWidget {
  const WorldClockScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('World Clock'), centerTitle: true),
      body: const Column(
        children: [
          _LocalTimeHero(),
          Divider(height: 1),
          Expanded(child: _WorldClockList()),
        ],
      ),
    );
  }
}

class _LocalTimeHero extends StatelessWidget {
  const _LocalTimeHero();

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 32, horizontal: 24),
      decoration: BoxDecoration(color: colorScheme.surface),
      child: Column(
        children: [
          Text(
            'Local (Lagos)',
            style: TextStyle(
              letterSpacing: 1.2,
              fontSize: 12,
              color: colorScheme.primary,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 8),
          Selector<ClockProvider, DateTime>(
            selector: (_, p) => p.utcTime,
            builder: (context, utc, _) {
              // UTC +1
              final local = utc.add(const Duration(hours: 1));
              return Column(
                children: [
                  Text(
                    DateFormat('HH:mm:ss').format(local),
                    style: const TextStyle(
                      fontSize: 54,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  Text(
                    DateFormat('EEEE, d MMM yyyy').format(local),
                    style: TextStyle(
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}

class _WorldClockList extends StatelessWidget {
  const _WorldClockList();

  @override
  Widget build(BuildContext context) {
    // some common cities
    // using fixed offsets for now (no DST handling)
    final List<Map<String, dynamic>> hubs = [
      {'city': 'London', 'offset': 0, 'label': 'GMT'},
      {'city': 'New York', 'offset': -5, 'label': 'EST'},
      {'city': 'San Francisco', 'offset': -8, 'label': 'PST'},
      {'city': 'Tokyo', 'offset': 9, 'label': 'JST'},
      {'city': 'Dubai', 'offset': 4, 'label': 'GST'},
    ];

    return ListView.separated(
      itemCount: hubs.length,
      separatorBuilder: (_, __) => const Divider(height: 1),
      itemBuilder: (context, index) {
        final hub = hubs[index];

        return Selector<ClockProvider, DateTime>(
          selector: (_, p) => p.getTimeForOffset(hub['offset']),
          builder: (context, time, _) => ListTile(
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
            title: Text(
              hub['city'],
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            ),
            subtitle: Text(
              hub['label'],
              style: const TextStyle(fontSize: 12),
            ),
            trailing: Text(
              DateFormat('HH:mm').format(time),
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w600,
                fontFamily: 'monospace',
              ),
            ),
          ),
        );
      },
    );
  }
}