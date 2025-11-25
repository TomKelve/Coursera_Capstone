import 'package:flutter/material.dart';

import '../models/analyze_response.dart';

class MealItemCard extends StatelessWidget {
  final MealItem item;

  const MealItemCard({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(14.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  item.label,
                  style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
                ),
                Chip(
                  label: Text('${(item.confidence * 100).toStringAsFixed(1)}%'),
                  backgroundColor: Colors.green.shade50,
                  labelStyle: TextStyle(color: Colors.green.shade800, fontWeight: FontWeight.w600),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text('Estimativa: ${item.gramsEstimated.toStringAsFixed(0)} g'),
            Text('Kcal: ${item.kcal.toStringAsFixed(0)}'),
            const SizedBox(height: 8),
            Row(
              children: [
                _macroChip('P', item.macros.protein, Colors.deepPurple.shade100, Colors.deepPurple.shade800),
                const SizedBox(width: 8),
                _macroChip('C', item.macros.carbs, Colors.orange.shade100, Colors.orange.shade800),
                const SizedBox(width: 8),
                _macroChip('G', item.macros.fat, Colors.teal.shade100, Colors.teal.shade800),
              ],
            )
          ],
        ),
      ),
    );
  }

  Widget _macroChip(String label, double value, Color background, Color textColor) {
    return Chip(
      label: Text('$label ${value.toStringAsFixed(1)} g'),
      backgroundColor: background,
      labelStyle: TextStyle(color: textColor, fontWeight: FontWeight.w600),
    );
  }
}
