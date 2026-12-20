import 'package:error_handler_with_result/error_handler_with_result.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';

import '../../../domain/dto/entities/download_platform_enum.dart';
import '../../../domain/dto/entities/landing_entity.dart';

class LandingStore extends ChangeNotifier
    implements ValueListenable<LandingStoreState> {
  final scrollController = ScrollController();
  final featuresKey = GlobalKey();
  final downloadsKey = GlobalKey();

  /// QUIRK: the language asked for last; answers for others come too late.
  String? requestedLanguageCode;

  LandingStoreState _state = LandingStoreState.initial();

  LandingStoreState get state => _state;

  set state(LandingStoreState newState) {
    _state = newState;
    notifyListeners();
  }

  @override
  LandingStoreState get value => _state;

  @override
  void dispose() {
    scrollController.dispose();
    super.dispose();
  }
}

sealed class LandingStoreState {
  const LandingStoreState();

  factory LandingStoreState.initial() = LandingStoreInitialState;

  factory LandingStoreState.loading() = LandingStoreLoadingState;

  factory LandingStoreState.failure(Failure failure) = LandingStoreFailureState;

  factory LandingStoreState.success(
    LandingEntity landing, {
    required DownloadPlatformEnum? visitorPlatform,
  }) = LandingStoreSuccessState;
}

class LandingStoreInitialState extends LandingStoreState {
  const LandingStoreInitialState();
}

class LandingStoreLoadingState extends LandingStoreState {
  const LandingStoreLoadingState();
}

class LandingStoreFailureState extends LandingStoreState {
  const LandingStoreFailureState(this.failure);

  final Failure failure;
}

class LandingStoreSuccessState extends LandingStoreState {
  const LandingStoreSuccessState(this.landing, {required this.visitorPlatform});

  final LandingEntity landing;

  /// The visitor's [DownloadPlatformEnum], null when the app has none for it.
  final DownloadPlatformEnum? visitorPlatform;
}
