import 'package:error_handler_with_result/error_handler_with_result.dart';

import '../dto/entities/download_platform_enum.dart';

abstract interface class DeviceRuntimeRepository {
  Future<Result<void>> openUrl(String url);

  /// Null when the app has no version for the visitor's device, as a phone.
  Future<Result<DownloadPlatformEnum?>> getVisitorPlatform();
}
