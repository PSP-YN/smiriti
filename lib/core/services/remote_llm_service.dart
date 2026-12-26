import 'dart:async';
import 'dart:convert';

import 'http_client.dart';
import 'secure_storage_service.dart';

enum LLMProvider { local, openai, anthropic, google }

class RemoteLLMService {
  RemoteLLMService._();

  static Future<bool> isConfigured(LLMProvider provider) async {
    switch (provider) {
      case LLMProvider.openai:
        final key = await SecureStorageService.getOpenAIKey();
        return key != null && key.trim().isNotEmpty;
      case LLMProvider.anthropic:
        final key = await SecureStorageService.getAnthropicKey();
        return key != null && key.trim().isNotEmpty;
      case LLMProvider.google:
        final key = await SecureStorageService.getGoogleKey();
        return key != null && key.trim().isNotEmpty;
      case LLMProvider.local:
        return false;
    }
  }

  static Future<String> generate({
    required String prompt,
    required LLMProvider provider,
    int maxTokens = 1000,
    double temperature = 0.7,
  }) async {
    switch (provider) {
      case LLMProvider.openai:
        return _generateOpenAI(prompt, maxTokens, temperature);
      case LLMProvider.anthropic:
        return _generateAnthropic(prompt, maxTokens, temperature);
      case LLMProvider.google:
        return _generateGoogle(prompt, maxTokens, temperature);
      default:
        throw UnsupportedError('Provider $provider is not a remote provider');
    }
  }

  static Future<String> _generateOpenAI(
      String prompt, int maxTokens, double temperature) async {
    final apiKey = await SecureStorageService.getOpenAIKey();
    if (apiKey == null || apiKey.trim().isEmpty) {
      throw Exception('OpenAI API Key not found. Add it in Settings.');
    }

    try {
      final response = await AppHttpClient.post(
        Uri.parse('https://api.openai.com/v1/chat/completions'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer ${apiKey.trim()}',
        },
        body: jsonEncode({
          'model': 'gpt-4o-mini',
          'messages': [
            {'role': 'user', 'content': prompt}
          ],
          'max_tokens': maxTokens,
          'temperature': temperature,
        }),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body) as Map<String, dynamic>;
        final choices = data['choices'] as List<dynamic>;
        return (choices.first as Map<String, dynamic>)['message']['content']
            as String;
      } else {
        throw Exception('OpenAI Error: HTTP ${response.statusCode}');
      }
    } on TimeoutException {
      throw Exception(
          'OpenAI request timed out. Please check your internet connection.');
    }
  }

  static Future<String> _generateAnthropic(
      String prompt, int maxTokens, double temperature) async {
    final apiKey = await SecureStorageService.getAnthropicKey();
    if (apiKey == null || apiKey.trim().isEmpty) {
      throw Exception('Anthropic API Key not found. Add it in Settings.');
    }

    try {
      final response = await AppHttpClient.post(
        Uri.parse('https://api.anthropic.com/v1/messages'),
        headers: {
          'Content-Type': 'application/json',
          'x-api-key': apiKey.trim(),
          'anthropic-version': '2023-06-01',
        },
        body: jsonEncode({
          'model': 'claude-3-5-sonnet-20241022',
          'max_tokens': maxTokens,
          'messages': [
            {'role': 'user', 'content': prompt}
          ],
          'temperature': temperature,
        }),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body) as Map<String, dynamic>;
        final content = data['content'] as List<dynamic>;
        return (content.first as Map<String, dynamic>)['text'] as String;
      } else {
        throw Exception('Anthropic Error: HTTP ${response.statusCode}');
      }
    } on TimeoutException {
      throw Exception(
          'Anthropic request timed out. Please check your internet connection.');
    }
  }

  static Future<String> _generateGoogle(
      String prompt, int maxTokens, double temperature) async {
    final apiKey = await SecureStorageService.getGoogleKey();
    if (apiKey == null || apiKey.trim().isEmpty) {
      throw Exception('Google AI API Key not found. Add it in Settings.');
    }

    try {
      final response = await AppHttpClient.post(
        Uri.parse(
            'https://generativelanguage.googleapis.com/v1beta/models/gemini-2.0-flash:generateContent'),
        headers: {
          'Content-Type': 'application/json',
          'x-goog-api-key': apiKey.trim(),
        },
        body: jsonEncode({
          'contents': [
            {
              'parts': [
                {'text': prompt}
              ]
            }
          ],
          'generationConfig': {
            'maxOutputTokens': maxTokens,
            'temperature': temperature,
          }
        }),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body) as Map<String, dynamic>;
        final candidates = data['candidates'] as List<dynamic>;
        final first = candidates.first as Map<String, dynamic>;
        final parts = first['content']['parts'] as List<dynamic>;
        return (parts.first as Map<String, dynamic>)['text'] as String;
      } else {
        throw Exception('Google AI Error: HTTP ${response.statusCode}');
      }
    } on TimeoutException {
      throw Exception(
          'Google AI request timed out. Please check your internet connection.');
    }
  }
}
