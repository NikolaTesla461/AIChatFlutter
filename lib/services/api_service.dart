import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  static Future<Map<String, dynamic>> sendMessage({
    required String message,
    required String provider,
    required String apiKey,
    String? model,
  }) async {
    final selectedModel = 'mistralai/mistral-7b-instruct-v0.1';
    final url = 'https://openrouter.ai/api/v1/chat/completions';

    try {
      final response = await http.post(
        Uri.parse(url),
        headers: {
          'Authorization': 'Bearer $apiKey',
          'Content-Type': 'application/json',
          'HTTP-Referer': 'http://localhost:8080',
          'X-Title': 'AI Chat Flutter',
        },
        body: jsonEncode({
          'model': selectedModel,
          'messages': [
            {
              'role': 'system',
              'content':
                  'Ты - полезный ассистент. Всегда отвечай на русском языке. Используй только русский язык.'
            },
            {'role': 'user', 'content': message}
          ],
        }),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return {
          'success': true,
          'content': data['choices'][0]['message']['content'] ?? 'No response',
          'usage': data['usage'],
          'model': selectedModel,
        };
      } else {
        return {
          'success': false,
          'error': 'Error ${response.statusCode}',
        };
      }
    } catch (e) {
      return {
        'success': false,
        'error': '$e',
      };
    }
  }
}
