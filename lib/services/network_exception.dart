/// 网络请求统一异常类
/// 提供更详细的错误信息，便于错误处理和调试
class NetworkException implements Exception {
  final String message;
  final int? statusCode;
  final String? body;
  final dynamic originalError;

  NetworkException({
    required this.message,
    this.statusCode,
    this.body,
    this.originalError,
  });

  @override
  String toString() {
    return 'NetworkException: $message (statusCode: $statusCode)';
  }

  /// 网络连接错误
  factory NetworkException.connectionError([dynamic originalError]) {
    return NetworkException(
      message: '网络连接失败，请检查网络设置',
      originalError: originalError,
    );
  }

  /// 超时错误
  factory NetworkException.timeoutError([dynamic originalError]) {
    return NetworkException(
      message: '请求超时，请稍后重试',
      originalError: originalError,
    );
  }

  /// 服务器错误 (4xx, 5xx)
  factory NetworkException.serverError(int statusCode, [String? body]) {
    String message;
    if (statusCode >= 500) {
      message = '服务器错误，请稍后重试';
    } else if (statusCode >= 400) {
      message = '请求错误: $statusCode';
    } else {
      message = '未知错误';
    }
    return NetworkException(
      message: message,
      statusCode: statusCode,
      body: body,
    );
  }

  /// 解析错误
  factory NetworkException.parseError([dynamic originalError]) {
    return NetworkException(
      message: '数据解析失败',
      originalError: originalError,
    );
  }

  /// 未知错误
  factory NetworkException.unknownError([dynamic originalError]) {
    return NetworkException(
      message: '未知错误，请稍后重试',
      originalError: originalError,
    );
  }
}