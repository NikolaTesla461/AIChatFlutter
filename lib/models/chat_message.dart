class ChatMessage {
  final String content;
  final bool isUser;
  final DateTime timestamp;
  final String? model;
  final int? totalTokens;

  ChatMessage({
    required this.content,
    required this.isUser,
    DateTime? timestamp,
    this.model,
    this.totalTokens,
  }) : timestamp = timestamp ?? DateTime.now();

  Map<String, dynamic> toJson() => {
        'content': content,
        'isUser': isUser,
        'timestamp': timestamp.toIso8601String(),
        'model': model,
        'totalTokens': totalTokens,
      };

  factory ChatMessage.fromJson(Map<String, dynamic> json) => ChatMessage(
        content: json['content'] ?? '',
        isUser: json['isUser'] ?? false,
        timestamp: json['timestamp'] != null
            ? DateTime.parse(json['timestamp'])
            : DateTime.now(),
        model: json['model'],
        totalTokens: json['totalTokens'],
      );
}