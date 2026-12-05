import 'package:flutter/material.dart';

import '../models/converter_data.dart';
import 'converter_page.dart';

/// The main screen where users choose a conversion category.
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  static const List<_ConverterCategory> _categories = [
    _ConverterCategory(
      title: 'Length Converter',
      description: 'Convert distance and length units.',
      icon: Icons.straighten_rounded,
      color: Colors.blue,
      type: ConverterType.length,
      units: ConverterUnits.length,
    ),
    _ConverterCategory(
      title: 'Weight Converter',
      description: 'Convert mass and weight units.',
      icon: Icons.scale_rounded,
      color: Colors.deepOrange,
      type: ConverterType.weight,
      units: ConverterUnits.weight,
    ),
    _ConverterCategory(
      title: 'Temperature Converter',
      description: 'Convert temperature units.',
      icon: Icons.thermostat_rounded,
      color: Colors.purple,
      type: ConverterType.temperature,
      units: ConverterUnits.temperature,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Unit Converter'), centerTitle: true),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final horizontalPadding = constraints.maxWidth > 600 ? 48.0 : 24.0;

            return ListView(
              padding: EdgeInsets.fromLTRB(
                horizontalPadding,
                32,
                horizontalPadding,
                24,
              ),
              children: [
                Text(
                  'Convert Anything Easily',
                  style: theme.textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Choose a category to quickly convert common units.',
                  style: theme.textTheme.bodyLarge?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: 28),
                ..._categories.map(
                  (category) => Padding(
                    padding: const EdgeInsets.only(bottom: 16),
                    child: _ConverterCard(category: category),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _ConverterCard extends StatelessWidget {
  const _ConverterCard({required this.category});

  final _ConverterCategory category;

  @override
  Widget build(BuildContext context) {
    return Card(
      key: Key(category.title),
      elevation: 3,
      shadowColor: category.color.withValues(alpha: 0.22),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => ConverterPage(
                title: category.title,
                type: category.type,
                units: category.units,
              ),
            ),
          );
        },
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: category.color.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Icon(category.icon, color: category.color, size: 30),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      category.title,
                      style: Theme.of(context).textTheme.titleLarge
                          ?.copyWith(fontWeight: FontWeight.w700),
                    ),
                    const SizedBox(height: 4),
                    Text(category.description),
                  ],
                ),
              ),
              const Icon(Icons.arrow_forward_ios_rounded, size: 18),
            ],
          ),
        ),
      ),
    );
  }
}

class _ConverterCategory {
  const _ConverterCategory({
    required this.title,
    required this.description,
    required this.icon,
    required this.color,
    required this.type,
    required this.units,
  });

  final String title;
  final String description;
  final IconData icon;
  final Color color;
  final ConverterType type;
  final List<ConverterUnit> units;
}
