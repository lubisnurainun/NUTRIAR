class ScanHistoryModel {
  final String id;
  final String userId;
  final String productName;

  final String servingSize;

  final double calories;
  final double fat;
  final double saturatedFat;
  final double protein;
  final double carbohydrate;
  final double sugar;
  final double fiber;
  final double sodium;
  final double cholesterol;

  final String recommendation;

  final DateTime scanDate;

  ScanHistoryModel({
    required this.id,
    required this.userId,
    required this.productName,
    required this.servingSize,
    required this.calories,
    required this.fat,
    required this.saturatedFat,
    required this.protein,
    required this.carbohydrate,
    required this.sugar,
    required this.fiber,
    required this.sodium,
    required this.cholesterol,
    required this.recommendation,
    required this.scanDate,
  });
}