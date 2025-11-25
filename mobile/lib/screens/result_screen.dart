import 'package:flutter/material.dart';

import '../models/analyze_response.dart';
import '../widgets/meal_item_card.dart';
import '../widgets/summary_card.dart';

class ResultScreen extends StatelessWidget {
  final AnalyzeResponse response;

  const ResultScreen({super.key, required this.response});

  double get _totalKcal => response.items.fold(0, (sum, item) => sum + item.kcal);
  double get _totalProtein => response.items.fold(0, (sum, item) => sum + item.macros.protein);
  double get _totalCarbs => response.items.fold(0, (sum, item) => sum + item.macros.carbs);
  double get _totalFat => response.items.fold(0, (sum, item) => sum + item.macros.fat);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Resultado'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SummaryCard(
              totalKcal: _totalKcal,
              protein: _totalProtein,
              carbs: _totalCarbs,
              fat: _totalFat,
            ),
            const SizedBox(height: 16),
            Text(
              'Itens detectados',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            ...response.items.map((item) => MealItemCard(item: item)),
            if (response.referenceObject != null) ...[
              const SizedBox(height: 16),
              _buildReferenceCard(context, response.referenceObject!),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildReferenceCard(BuildContext context, ReferenceObject ref) {
    final theme = Theme.of(context);
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(14.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Objeto de referência',
              style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                const Icon(Icons.straighten),
                const SizedBox(width: 8),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Tipo: ${ref.type}'),
                      Text('BBOX: ${ref.bbox.map((v) => v.toStringAsFixed(1)).join(', ')}'),
                      Text('Escala: ${ref.scaleCmPerPx.toStringAsFixed(4)} cm/px'),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
