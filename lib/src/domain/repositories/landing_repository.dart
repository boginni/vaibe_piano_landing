import 'package:error_handler_with_result/error_handler_with_result.dart';

import '../dto/entities/landing_entity.dart';

abstract interface class LandingRepository {
  /// What the page was built with: ready at once, even with GitHub out of reach.
  Future<Result<LandingEntity>> getBundledLanding(String languageCode);

  /// What is in the repository on GitHub now.
  Future<Result<LandingEntity>> getLatestLanding(String languageCode);
}
