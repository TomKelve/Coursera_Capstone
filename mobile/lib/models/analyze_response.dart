class AnalyzeResponse {
  final List<MealItem> items;
  final ReferenceObject? referenceObject;

  AnalyzeResponse({
    required this.items,
    this.referenceObject,
  });

  factory AnalyzeResponse.fromJson(Map<String, dynamic> json) {
    final itemsJson = json['items'] as List<dynamic>? ?? [];
    return AnalyzeResponse(
      items: itemsJson.map((e) => MealItem.fromJson(e as Map<String, dynamic>)).toList(),
      referenceObject: json['reference_object'] != null
          ? ReferenceObject.fromJson(json['reference_object'] as Map<String, dynamic>)
          : null,
    );
  }
}

class MealItem {
  final String label;
  final double confidence;
  final List<List<double>> maskPolygon;
  final double gramsEstimated;
  final double kcal;
  final Macros macros;

  MealItem({
    required this.label,
    required this.confidence,
    required this.maskPolygon,
    required this.gramsEstimated,
    required this.kcal,
    required this.macros,
  });

  factory MealItem.fromJson(Map<String, dynamic> json) {
    final polygon = (json['mask_polygon'] as List<dynamic>? ?? [])
        .map((point) => (point as List<dynamic>).map((p) => (p as num).toDouble()).toList())
        .toList();
    return MealItem(
      label: json['label'] as String? ?? 'desconhecido',
      confidence: (json['confidence'] as num?)?.toDouble() ?? 0,
      maskPolygon: polygon,
      gramsEstimated: (json['grams_estimated'] as num?)?.toDouble() ?? 0,
      kcal: (json['kcal'] as num?)?.toDouble() ?? 0,
      macros: Macros.fromJson(json['macros'] as Map<String, dynamic>? ?? {}),
    );
  }
}

class ReferenceObject {
  final String type;
  final List<double> bbox;
  final double scaleCmPerPx;

  ReferenceObject({
    required this.type,
    required this.bbox,
    required this.scaleCmPerPx,
  });

  factory ReferenceObject.fromJson(Map<String, dynamic> json) {
    return ReferenceObject(
      type: json['type'] as String? ?? 'desconhecido',
      bbox: (json['bbox'] as List<dynamic>? ?? []).map((e) => (e as num).toDouble()).toList(),
      scaleCmPerPx: (json['scale_cm_per_px'] as num?)?.toDouble() ?? 0,
    );
  }
}

class Macros {
  final double protein;
  final double carbs;
  final double fat;

  Macros({
    required this.protein,
    required this.carbs,
    required this.fat,
  });

  factory Macros.fromJson(Map<String, dynamic> json) {
    return Macros(
      protein: (json['p'] as num?)?.toDouble() ?? 0,
      carbs: (json['c'] as num?)?.toDouble() ?? 0,
      fat: (json['f'] as num?)?.toDouble() ?? 0,
    );
  }
}
