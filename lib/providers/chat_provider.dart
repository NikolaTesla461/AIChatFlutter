import 'package:flutter/material.dart';
import '../models/chat_message.dart';
import '../models/token_usage.dart';
import '../services/api_service.dart';
import '../services/storage_service.dart';
import 'settings_provider.dart';
import 'statistics_provider.dart';

class ChatProvider extends ChangeNotifier {
  List<ChatMessage> _messages = [];
  bool _isLoading = false;
  String _error = '';

  List<ChatMessage> get messages => _messages;
  bool get isLoading => _isLoading;
  String get error => _error;

  ChatProvider() {
    _loadMessages();
  }

  Future<void> _loadMessages() async {
    _messages = await StorageService.loadMessages();
    notifyListeners();
  }

  Future<void> sendMessage({
    required String content,
    required SettingsProvider settings,
    required StatisticsProvider statistics,
  }) async {
    if (content.trim().isEmpty || settings.currentApiKey.isEmpty) return;

    _error = '';
    _isLoading = true;

    final userMessage = ChatMessage(content: content, isUser: true);
    _messages.add(userMessage);
    notifyListeners();

    try {
      final result = await ApiService.sendMessage(
        message: content,
        provider: settings.selectedProvider,
        apiKey: settings.currentApiKey,
      );

      if (result['success'] == true) {
        final aiMessage = ChatMessage(
          content: result['content'],
          isUser: false,
          model: result['model'],
          totalTokens: result['usage']?['total_tokens'],
        );
        _messages.add(aiMessage);

        if (result['usage'] != null) {
          statistics.addUsage(TokenUsage(
            date: DateTime.now().toIso8601String().split('T')[0],
            model: result['model'] ?? 'unknown',
            promptTokens: result['usage']['prompt_tokens'] ?? 0,
            completionTokens: result['usage']['completion_tokens'] ?? 0,
            totalTokens: result['usage']['total_tokens'] ?? 0,
            cost: _calculateCost(
              result['usage']['total_tokens'] ?? 0,
              result['model'] ?? 'gpt-3.5-turbo',
            ),
          ));
        }
      } else {
        _error = result['error'] ?? 'Неизвестная ошибка';
      }
    } catch (e) {
      _error = 'Ошибка: $e';
    }

    _isLoading = false;
    notifyListeners();
    await StorageService.saveMessages(_messages);
  }

  double _calculateCost(int tokens, String model) {
    final prices = {
      'gpt-4': 0.03,
      'gpt-4-turbo': 0.01,
      'gpt-3.5-turbo': 0.002,
    };
    final price = prices[model] ?? 0.002;
    return (tokens / 1000) * price;
  }

  Future<void> clearChat() async {
    _messages.clear();
    _error = '';
    notifyListeners();
    await StorageService.saveMessages([]);
  }
}