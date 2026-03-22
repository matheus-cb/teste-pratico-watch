// Copie este arquivo para api_constants.dart e preencha com suas chaves
import 'package:flutter/foundation.dart' show kIsWeb;

abstract class ApiConstants {
  static const String _apiBaseUrl =
      'https://simple-test-api-s02c.onrender.com';
  static const String _proxyBaseUrl = 'http://localhost:3000';

  static String get baseUrl => kIsWeb ? _proxyBaseUrl : _apiBaseUrl;

  static String get shelvesUrl =>
      '$baseUrl/${kIsWeb ? '$_apiBaseUrl/shelves' : 'shelves'}';

  static const Duration connectTimeout = Duration(seconds: 15);

  static const String geminiApiKey = 'SUA_CHAVE_AQUI';
  static const String _geminiEndpointUrl =
      'https://generativelanguage.googleapis.com/v1beta/models/gemini-2.0-flash:generateContent';

  static String get geminiEndpoint =>
      kIsWeb ? '$_proxyBaseUrl/$_geminiEndpointUrl' : _geminiEndpointUrl;
}
