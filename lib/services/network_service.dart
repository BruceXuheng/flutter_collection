import 'dart:convert';
import 'package:http/http.dart' as http;
import 'api_config.dart';
import 'network_exception.dart';

/// 网络请求服务类
/// 提供 GET、POST 等 HTTP 请求方法，统一处理错误和响应
class NetworkService {
  // 使用单例模式
  static final NetworkService _instance = NetworkService._internal();
  factory NetworkService() => _instance;
  NetworkService._internal();

  late final http.Client _client;

  /// 初始化客户端配置
  void init({http.Client? client}) {
    _client = client ??
        http.Client();
  }

  /// 统一的 GET 请求
  Future<String> get(
    String url, {
    Map<String, String>? headers,
    Duration? timeout,
  }) async {
    return _request(
      () => _client.get(
        Uri.parse(url),
        headers: _mergeHeaders(headers),
      ),
      timeout: timeout ?? ApiConfig.receiveTimeout,
    );
  }

  /// 统一的 POST 请求
  Future<String> post(
    String url, {
    Map<String, String>? headers,
    Map<String, dynamic>? body,
    Duration? timeout,
  }) async {
    return _request(
      () => _client.post(
        Uri.parse(url),
        headers: _mergeHeaders(headers),
        body: body != null ? jsonEncode(body) : null,
      ),
      timeout: timeout ?? ApiConfig.receiveTimeout,
    );
  }

  /// 统一的 PUT 请求
  Future<String> put(
    String url, {
    Map<String, String>? headers,
    Map<String, dynamic>? body,
    Duration? timeout,
  }) async {
    return _request(
      () => _client.put(
        Uri.parse(url),
        headers: _mergeHeaders(headers),
        body: body != null ? jsonEncode(body) : null,
      ),
      timeout: timeout ?? ApiConfig.receiveTimeout,
    );
  }

  /// 统一的 DELETE 请求
  Future<String> delete(
    String url, {
    Map<String, String>? headers,
    Duration? timeout,
  }) async {
    return _request(
      () => _client.delete(
        Uri.parse(url),
        headers: _mergeHeaders(headers),
      ),
      timeout: timeout ?? ApiConfig.receiveTimeout,
    );
  }

  /// 执行请求的内部方法
  Future<String> _request(
    Future<http.Response> Function() requestFn,
    Duration timeout,
  ) async {
    try {
      final response = await requestFn().timeout(timeout);
      return _handleResponse(response);
    } on NetworkException {
      rethrow;
    } catch (e) {
      throw _handleError(e);
    }
  }

  /// 处理响应
  String _handleResponse(http.Response response) {
    if (response.statusCode >= 200 && response.statusCode < 300) {
      return response.body;
    } else {
      throw NetworkException.serverError(
        response.statusCode,
        response.body,
      );
    }
  }

  /// 处理错误
  NetworkException _handleError(dynamic error) {
    final errorStr = error.toString();

    if (errorStr.contains('SocketException') ||
        errorStr.contains('HandshakeException')) {
      return NetworkException.connectionError(error);
    } else if (errorStr.contains('TimeoutException')) {
      return NetworkException.timeoutError(error);
    } else if (errorStr.contains('FormatException')) {
      return NetworkException.parseError(error);
    }

    return NetworkException.unknownError(error);
  }

  /// 合并请求头
  Map<String, String> _mergeHeaders(Map<String, String>? headers) {
    final merged = Map<String, String>.from(ApiConfig.defaultHeaders);
    if (headers != null) {
      merged.addAll(headers);
    }
    return merged;
  }

  /// 关闭客户端
  void close() {
    _client.close();
  }
}