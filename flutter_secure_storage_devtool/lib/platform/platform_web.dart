/// Platform implementation for web environments that don't support dart:io
/// All platform checks return false on web since they're not applicable
library;

import 'package:web/web.dart' as web;

class Platform {
  static bool get isAndroid => false;
  static bool get isIOS => false;
  static bool get isMacOS => false;
  static bool get isWindows => false;
  static bool get isLinux => false;
}

Future<Map<String, String>> getDeviceInfo() async {
  final navigator = web.window.navigator;
  final browserName = _browserName(navigator.userAgent);
  final platform = navigator.platform.isEmpty ? 'Web' : navigator.platform;

  return {
    'deviceId': 'web-${browserName.toLowerCase()}',
    'deviceName': '$browserName on $platform',
  };
}

String _browserName(String userAgent) {
  if (userAgent.contains('Edg/')) return 'Edge';
  if (userAgent.contains('Firefox/')) return 'Firefox';
  if (userAgent.contains('Chrome/') || userAgent.contains('Chromium/')) {
    return 'Chrome';
  }
  if (userAgent.contains('Safari/')) return 'Safari';
  return 'Browser';
}
