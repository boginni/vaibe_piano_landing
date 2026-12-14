import 'download_platform_enum.dart';

class DownloadEntity {
  const DownloadEntity({required this.platform, this.url});

  final DownloadPlatformEnum platform;

  /// Null until there is something to download.
  final String? url;
}
