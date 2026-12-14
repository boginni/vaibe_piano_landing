import 'package:error_handler_with_result/error_handler_with_result.dart';

import '../../domain/dto/entities/download_platform_enum.dart';
import '../../domain/repositories/device_runtime_repository.dart';
import '../datasources/device_runtime_datasource.dart';

class DeviceRuntimeRepositoryImpl implements DeviceRuntimeRepository {
  const DeviceRuntimeRepositoryImpl(this.datasource);

  final DeviceRuntimeDatasource datasource;

  @override
  Future<Result<void>> openUrl(String url) async {
    try {
      await datasource.openUrl(url);

      return const Result.success();
    } catch (e, s) {
      return Result.failureFromCatch(e, s);
    }
  }

  @override
  Future<Result<DownloadPlatformEnum?>> getVisitorPlatform() async {
    try {
      return Result.success(datasource.getVisitorPlatform());
    } catch (e, s) {
      return Result.failureFromCatch(e, s);
    }
  }
}
