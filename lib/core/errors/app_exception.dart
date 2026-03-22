enum AppExceptionType { network, server, parse }

class AppException implements Exception {
  final AppExceptionType type;
  final String message;
  final int? statusCode;

  AppException._({
    required this.type,
    required this.message,
    this.statusCode,
  });

  factory AppException.network([String? message]) {
    return AppException._(
      type: AppExceptionType.network,
      message: message ??
          'Erro de conexão. Verifique sua internet e tente novamente.',
    );
  }

  factory AppException.server({int? statusCode, String? message}) {
    return AppException._(
      type: AppExceptionType.server,
      message: message ??
          'Erro no servidor. Tente novamente em alguns instantes.',
      statusCode: statusCode,
    );
  }

  factory AppException.parse([String? message]) {
    return AppException._(
      type: AppExceptionType.parse,
      message: message ??
          'Erro ao processar os dados recebidos.',
    );
  }

  @override
  String toString() => message;
}
