import 'dart:convert';
import 'package:dio/dio.dart';
import '../config/app_config.dart';

class DeepSeekService {
  final Dio _dio;
  final String apiKey;

  DeepSeekService({String? apiKey})
      : apiKey = apiKey ?? AppConfig.deepseekApiKey,
        _dio = Dio(BaseOptions(
          baseUrl: AppConfig.deepseekBaseUrl,
          connectTimeout: const Duration(seconds: 30),
          receiveTimeout: const Duration(seconds: 120),
          headers: {
            'Content-Type': 'application/json',
            'Accept': 'application/json',
          },
        ));

  /// Call DeepSeek chat completion
  Future<String> chat({
    required String systemPrompt,
    required String userMessage,
    double temperature = 0.7,
    int maxTokens = 4096,
  }) async {
    try {
      final response = await _dio.post(
        '/chat/completions',
        options: Options(headers: {
          'Authorization': 'Bearer $apiKey',
        }),
        data: {
          'model': AppConfig.deepseekModel,
          'messages': [
            {'role': 'system', 'content': systemPrompt},
            {'role': 'user', 'content': userMessage},
          ],
          'temperature': temperature,
          'max_tokens': maxTokens,
          'stream': false,
        },
      );

      final data = response.data as Map<String, dynamic>;
      final choices = data['choices'] as List<dynamic>?;
      if (choices != null && choices.isNotEmpty) {
        return (choices[0] as Map)['message']['content'] as String? ?? '';
      }
      return '';
    } on DioException catch (e) {
      if (e.response?.statusCode == 401) {
        throw Exception('DeepSeek API Key 无效，请检查配置');
      }
      if (e.response?.statusCode == 429) {
        throw Exception('API请求过于频繁，请稍后再试');
      }
      throw Exception('AI服务暂时不可用: ${e.message}');
    }
  }

  /// Call DeepSeek and parse JSON response
  Future<Map<String, dynamic>> chatJson({
    required String systemPrompt,
    required String userMessage,
    double temperature = 0.3,
    int maxTokens = 8192,
  }) async {
    final text = await chat(
      systemPrompt: '$systemPrompt\n\n请只返回JSON格式数据，不要包含其他文字。',
      userMessage: userMessage,
      temperature: temperature,
      maxTokens: maxTokens,
    );
    return _extractJson(text);
  }

  /// Stream chat completion
  Stream<String> chatStream({
    required String systemPrompt,
    required String userMessage,
    double temperature = 0.7,
    int maxTokens = 4096,
  }) async* {
    try {
      final response = await _dio.post(
        '/chat/completions',
        options: Options(
          headers: {
            'Authorization': 'Bearer $apiKey',
          },
          responseType: ResponseType.stream,
        ),
        data: {
          'model': AppConfig.deepseekModel,
          'messages': [
            {'role': 'system', 'content': systemPrompt},
            {'role': 'user', 'content': userMessage},
          ],
          'temperature': temperature,
          'max_tokens': maxTokens,
          'stream': true,
        },
      );

      await for (final chunk in response.data.stream) {
        final text = _parseStreamChunk(chunk as String);
        if (text.isNotEmpty) yield text;
      }
    } on DioException catch (e) {
      yield 'AI服务暂时不可用: ${e.message}';
    }
  }

  String _parseStreamChunk(String chunk) {
    final lines = chunk.split('\n');
    final buffer = StringBuffer();
    for (final line in lines) {
      if (line.startsWith('data: ') && line != 'data: [DONE]') {
        try {
          final json = jsonDecode(line.substring(6)) as Map<String, dynamic>;
          final choices = json['choices'] as List<dynamic>?;
          if (choices != null && choices.isNotEmpty) {
            final delta = choices[0]['delta'] as Map<String, dynamic>?;
            if (delta != null && delta['content'] != null) {
              buffer.write(delta['content'] as String);
            }
          }
        } catch (_) {}
      }
    }
    return buffer.toString();
  }

  /// Extract JSON from response text that may have markdown code fences
  Map<String, dynamic> _extractJson(String text) {
    String jsonStr = text.trim();
    // Remove markdown code fences
    final match = RegExp(r'```(?:json)?\s*([\s\S]*?)```').firstMatch(jsonStr);
    if (match != null) {
      jsonStr = match.group(1)!.trim();
    }
    try {
      return jsonDecode(jsonStr) as Map<String, dynamic>;
    } catch (_) {
      // Try to find JSON-like content
      final jsonMatch =
          RegExp(r'\{[\s\S]*\}').firstMatch(jsonStr);
      if (jsonMatch != null) {
        try {
          return jsonDecode(jsonMatch.group(0)!) as Map<String, dynamic>;
        } catch (_) {}
      }
      throw Exception('无法解析AI返回的数据格式');
    }
  }
}
