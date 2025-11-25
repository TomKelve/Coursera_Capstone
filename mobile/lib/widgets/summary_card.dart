import 'package:flutter/material.dart';

class SummaryCard extends StatelessWidget {
  final double totalKcal;
  final double protein;
  final double carbs;
  final double fat;

  const SummaryCard({
    super.key,
    required this.totalKcal,
    required this.protein,
    required this.carbs,
    required this.fat,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      color: theme.colorScheme.primaryContainer,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Resumo da refeição',
              style: theme.textTheme.titleMedium?.copyWith(
                color: theme.colorScheme.onPrimaryContainer,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              '${totalKcal.toStringAsFixed(0)} kcal',
              style: theme.textTheme.headlineSmall?.copyWith(
                color: theme.colorScheme.onPrimaryContainer,
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                _macroPill('Proteína', protein, theme.colorScheme.onPrimaryContainer),
                const SizedBox(width: 8),
                _macroPill('Carbo', carbs, theme.colorScheme.onPrimaryContainer),
                const SizedBox(width: 8),
                _macroPill('Gordura', fat, theme.colorScheme.onPrimaryContainer),
              ],
            )
          ],
        ),
      ),
    );
  }

  Widget _macroPill(String label, double value, Color textColor) {
    return Chip(
      label: Text('$label ${value.toStringAsFixed(1)}g'),
      labelStyle: TextStyle(color: textColor, fontWeight: FontWeight.w700),
      backgroundColor: Colors.white.withOpacity(0.2),
    );
  }
}
