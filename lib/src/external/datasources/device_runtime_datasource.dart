import 'package:flutter/foundation.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../domain/dto/entities/download_platform_enum.dart';

class DeviceRuntimeDatasource {
  const DeviceRuntimeDatasource();

  Future<void> openUrl(String url) async {
    final isOpened = await launchUrl(Uri.parse(url));

    if (isOpened == false) {
      throw Exception('Could not open $url');
    }
  }

  DownloadPlatformEnum? getVisitorPlatform() {
    return switch (defaultTargetPlatform) {
      TargetPlatform.linux => DownloadPlatformEnum.linux,
      TargetPlatform.windows => DownloadPlatformEnum.windows,
      TargetPlatform.macOS => DownloadPlatformEnum.macos,
      TargetPlatform.android => DownloadPlatformEnum.android,
      TargetPlatform.iOS => DownloadPlatformEnum.ios,
      _ => null,
    };
  }
}
