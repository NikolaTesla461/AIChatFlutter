import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/chat_message.dart';
import '../models/token_usage.dart';

class StorageService {
  static const _messagesKey = 'chat_messages';
  static const _usageKey = 'token_usage';
  static const _settingsKey = 'app_settings';

  static Future<void> saveMessages(List<ChatMessage> messages) async {
    final prefs = await SharedPreferences.getInstance();
    final jsonList = messages.map((m) => jsonEncode(m.toJson())).toList();
    await prefs.setStringList(_messagesKey, jsonList);
  }

  static Future<List<ChatMessage>> loadMessages() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonList = prefs.getStringList(_messagesKey) ?? [];
    return jsonList.map((j) => ChatMessage.fromJson(jsonDecode(j))).toList();
  }

  static Future<void> saveTokenUsage(List<TokenUsage> usage) async {
    final prefs = await SharedPreferences.getInstance();
    final jsonList = usage.map((u) => jsonEncode(u.toJson())).toList();
    await prefs.setStringList(_usageKey, jsonList);
  }

  static Future<List<TokenUsage>> loadTokenUsage() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonList = prefs.getStringList(_usageKey) ?? [];
    return jsonList.map((j) => TokenUsage.fromJson(jsonDecode(j))).toList();
  }

  static Future<void> saveSettings(Map<String, String> settings) async {
    final prefs = await SharedPreferences.getInstance();
    final jsonStr = jsonEncode(settings);
    await prefs.setString(_settingsKey, jsonStr);
  }

  static Future<Map<String, String>> loadSettings() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonStr = prefs.getString(_settingsKey);
    if (jsonStr == null) return {};
    return Map<String, String>.from(jsonDecode(jsonStr));
  }
}