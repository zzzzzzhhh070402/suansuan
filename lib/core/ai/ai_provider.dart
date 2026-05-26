import 'package:flutter/material.dart';
import 'deepseek_service.dart';

class AiProvider extends ChangeNotifier {
  final DeepSeekService _service;
  bool _isStreaming = false;

  AiProvider({String? apiKey})
      : _service = DeepSeekService(apiKey: apiKey);

  bool get isStreaming => _isStreaming;

  /// Get a single-shot AI interpretation
  Future<String> interpret({
    required String systemPrompt,
    required String userMessage,
  }) async {
    _isStreaming = true;
    notifyListeners();
    try {
      final result = await _service.chat(
        systemPrompt: systemPrompt,
        userMessage: userMessage,
      );
      return result;
    } finally {
      _isStreaming = false;
      notifyListeners();
    }
  }

  /// Stream AI interpretation for real-time display
  Stream<String> interpretStream({
    required String systemPrompt,
    required String userMessage,
  }) {
    _isStreaming = true;
    notifyListeners();
    return _service.chatStream(
      systemPrompt: systemPrompt,
      userMessage: userMessage,
    );
  }
}
