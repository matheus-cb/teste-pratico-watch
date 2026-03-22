import 'package:dio/dio.dart';

import '../../core/constants/api_constants.dart';
import '../../core/errors/app_exception.dart';
import '../models/shelf_item_model.dart';
import '../models/shelf_model.dart';

class GeminiService {
  final Dio _dio = Dio(BaseOptions(
    connectTimeout: const Duration(seconds: 15),
    receiveTimeout: const Duration(seconds: 30),
  ));

  final Map<int, String> _summaryCache = {};

  Future<String> _generate(String prompt) async {
    try {
      final response = await _dio.post(
        '${ApiConstants.geminiEndpoint}?key=${ApiConstants.geminiApiKey}',
        data: {
          'contents': [
            {
              'parts': [
                {'text': prompt}
              ]
            }
          ],
          'generationConfig': {
            'maxOutputTokens': 150,
            'temperature': 0.3,
          },
        },
      );

      final text = response.data['candidates'][0]['content']['parts'][0]
          ['text'] as String;
      return text.trim();
    } catch (_) {
      rethrow;
    }
  }

  Future<String> summarizeNews(ShelfItemModel item) async {
    final cached = _summaryCache[item.id];
    if (cached != null) return cached;

    try {
      final prompt =
          'Você é um assistente de uma plataforma de streaming esportivo. '
          'Escreva um resumo objetivo de 2 a 3 frases sobre esta notícia esportiva, '
          'em português brasileiro. '
          'Título: ${item.title}. '
          'Contexto: ${item.subtitle}.';

      final result = await _generate(prompt);
      _summaryCache[item.id] = result;
      return result;
    } catch (_) {
      throw AppException.parse(
        'Não foi possível gerar o resumo. Tente novamente.',
      );
    }
  }

  Future<String> askAssistant({
    required String question,
    required List<ShelfModel> shelves,
  }) async {
    try {
      final contextText = shelves
          .map((s) => '${s.title}: ${s.items.map((i) => i.title).join(', ')}')
          .join('\n');

      final prompt =
          'Você é um assistente de uma plataforma de streaming esportivo. '
          'O usuário está vendo a homepage com o seguinte conteúdo disponível:\n'
          '$contextText\n\n'
          'Responda a pergunta do usuário de forma objetiva e amigável, '
          'em português brasileiro, em no máximo 3 frases.\n\n'
          'Pergunta: $question';

      return await _generate(prompt);
    } catch (_) {
      throw AppException.parse(
        'Não foi possível processar sua pergunta. Tente novamente.',
      );
    }
  }
}
