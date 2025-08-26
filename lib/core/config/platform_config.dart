import 'dart:io' show Platform;

import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:package_info_plus/package_info_plus.dart';

class PlatformConfig {
  static String get platformName {
    if (kIsWeb) return 'web';
    if (Platform.isAndroid) return 'android';
    if (Platform.isIOS) return 'ios';
    if (Platform.isMacOS) return 'macos';
    if (Platform.isWindows) return 'windows';
    if (Platform.isLinux) return 'linux';
    return 'unknown';
  }

  static Future<PackageInfo> get packageInfo => PackageInfo.fromPlatform();

  static Future<String> get appVersion async {
    final info = await packageInfo;
    return info.version;
  }

  static Future<String> get buildNumber async {
    final info = await packageInfo;
    return info.buildNumber;
  }

  static Future<String> get bundleId async {
    final info = await packageInfo;
    return info.packageName;
  }

  static bool get isAndroid => Platform.isAndroid;

  static bool get isIOS => Platform.isIOS;

  static bool get isWeb => kIsWeb;

  static bool get isDesktop =>
      Platform.isWindows || Platform.isMacOS || Platform.isLinux;

  static bool get isMobile => Platform.isAndroid || Platform.isIOS;
}
