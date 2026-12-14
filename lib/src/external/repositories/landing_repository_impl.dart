import 'package:error_handler_with_result/error_handler_with_result.dart';

import '../../domain/dto/entities/landing_entity.dart';
import '../../domain/repositories/landing_repository.dart';
import '../datasources/landing_datasource.dart';

class LandingRepositoryImpl implements LandingRepository {
  const LandingRepositoryImpl({
    required this.bundledDatasource,
    required this.latestDatasource,
  });

  final LandingDatasource bundledDatasource;
  final LandingDatasource latestDatasource;

  @override
  Future<Result<LandingEntity>> getBundledLanding(String languageCode) async {
    try {
      return Result.success(
        LandingEntity(
          texts: await bundledDatasource.getTexts(languageCode),
          releases: await bundledDatasource.getReleases(),
        ),
      );
    } catch (e, s) {
      return Result.failureFromCatch(e, s);
    }
  }

  @override
  Future<Result<LandingEntity>> getLatestLanding(String languageCode) async {
    try {
      return Result.success(
        LandingEntity(
          texts: await latestDatasource.getTexts(languageCode),
          releases: await latestDatasource.getReleases(),
        ),
      );
    } catch (e, s) {
      return Result.failureFromCatch(e, s);
    }
  }
}
