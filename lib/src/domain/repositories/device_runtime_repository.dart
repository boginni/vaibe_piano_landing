import 'package:error_handler_with_result/error_handler_with_result.dart';

import '../dto/entities/download_platform_enum.dart';

abstract interface class DeviceRuntimeRepository {
  Future<Result<void>> openUrl(String url);

  /// Returns the visitor's [DownloadPlatformEnum], or null when the app has none.
  Future<Result<DownloadPlatformEnum?>> getVisitorPlatform();
}
