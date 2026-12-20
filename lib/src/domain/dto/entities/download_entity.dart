import 'download_platform_enum.dart';

class DownloadEntity {
  const DownloadEntity({required this.platform, this.url});

  final DownloadPlatformEnum platform;

  /// The file's address, null until [platform] has a release.
  final String? url;
}
