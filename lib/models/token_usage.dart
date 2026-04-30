class TokenUsage {
  final String date;
  final String model;
  final int promptTokens;
  final int completionTokens;
  final int totalTokens;
  final double cost;

  TokenUsage({
    required this.date,
    required this.model,
    required this.promptTokens,
    required this.completionTokens,
    required this.totalTokens,
    required this.cost,
  });

  Map<String, dynamic> toJson() => {
        'date': date,
        'model': model,
        'promptTokens': promptTokens,
        'completionTokens': completionTokens,
        'totalTokens': totalTokens,
        'cost': cost,
      };

  factory TokenUsage.fromJson(Map<String, dynamic> json) => TokenUsage(
        date: json['date'] ?? '',
        model: json['model'] ?? '',
        promptTokens: json['promptTokens'] ?? 0,
        completionTokens: json['completionTokens'] ?? 0,
        totalTokens: json['totalTokens'] ?? 0,
        cost: (json['cost'] ?? 0.0).toDouble(),
      );
}