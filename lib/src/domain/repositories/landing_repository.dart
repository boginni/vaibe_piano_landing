import 'package:error_handler_with_result/error_handler_with_result.dart';

import '../dto/entities/landing_entity.dart';

abstract interface class LandingRepository {
  /// Returns the [LandingEntity] built into the page, ready even without GitHub.
  Future<Result<LandingEntity>> getBundledLanding(String languageCode);

  /// Returns the [LandingEntity] in the repository on GitHub now.
  Future<Result<LandingEntity>> getLatestLanding(String languageCode);
}
