/// API 配置管理
/// 统一管理 API 地址、超时时间等配置
class ApiConfig {
  // 基础 URL
  static const String baseUrl = 'https://api.example.com';

  // 超时配置
  static const Duration connectTimeout = Duration(seconds: 10);
  static const Duration receiveTimeout = Duration(seconds: 30);

  // 请求头
  static Map<String, String> get defaultHeaders => {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
        'User-Agent':
            'Mozilla/5.0 (iPhone; CPU iPhone OS 10_3_1 like Mac OS X) AppleWebKit/603.1.30 (KHTML, like Gecko) Version/10.0 Mobile/14E304 Safari/602.1',
      };

  // API 端点
  static const Map<String, String> endpoints = {
    'home': '/api/home',
    'detail': '/api/detail',
    'login': '/api/login',
    'user': '/api/user',
  };

  /// 获取完整 URL
  static String getFullUrl(String endpoint) {
    return '$baseUrl${endpoints[endpoint] ?? endpoint}';
  }
}