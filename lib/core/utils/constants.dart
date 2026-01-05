import 'package:flutter/foundation.dart';

class AppConstants {
  // Optional overrides:
  // flutter run --dart-define=API_BASE_URL=http://192.168.1.153:5000/api
  // flutter run --dart-define=SERVER_BASE_URL=http://192.168.1.153:5000
  // For Android emulator, use:
  // flutter run --dart-define=SERVER_BASE_URL=http://10.0.2.2:5000
  static const String _defaultDeviceServerBase = 'http://192.168.1.4:5000';
  static const String _apiBaseUrlFromEnv =
      String.fromEnvironment('API_BASE_URL', defaultValue: '');
  static const String _serverBaseUrlFromEnv =
      String.fromEnvironment('SERVER_BASE_URL', defaultValue: '');

  static String get baseUrl {
    if (_apiBaseUrlFromEnv.isNotEmpty) {
      return _normalizeApiBase(_apiBaseUrlFromEnv);
    }

    if (_serverBaseUrlFromEnv.isNotEmpty) {
      return '${_trimTrailingSlash(_serverBaseUrlFromEnv)}/api';
    }

    return kIsWeb ? 'http://localhost:5000/api' : '$_defaultDeviceServerBase/api';
  }

  static String get imageBaseUrl {
    if (_serverBaseUrlFromEnv.isNotEmpty) {
      return _trimTrailingSlash(_serverBaseUrlFromEnv);
    }

    if (_apiBaseUrlFromEnv.isNotEmpty) {
      return _normalizeApiBase(_apiBaseUrlFromEnv).replaceFirst(
        RegExp(r'/api$'),
        '',
      );
    }

    return kIsWeb ? 'http://localhost:5000' : _defaultDeviceServerBase;
  }

  static String _normalizeApiBase(String url) {
    final trimmed = _trimTrailingSlash(url.trim());
    return trimmed.endsWith('/api') ? trimmed : '$trimmed/api';
  }

  static String _trimTrailingSlash(String url) {
    return url.endsWith('/') ? url.substring(0, url.length - 1) : url;
  }
}
