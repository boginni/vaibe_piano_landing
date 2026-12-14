import 'package:custom_go_router/custom_go_router.dart';
import 'package:flutter/material.dart';

import '../app/app_dependencies.dart';
import 'controllers/landing_controller.dart';
import 'controllers/landing_store.dart';
import 'pages/landing_page.dart';

class LandingRouteConfig extends AppRouteConfig {
  static const basePath = '/';

  @override
  final fullPath = basePath;

  @override
  bool hasValidParams(Map<String, String> params, {Object? extra}) {
    return true;
  }

  @override
  AppRoute getRouteFromParams(Map<String, String> params) {
    return LandingRoute();
  }
}

class LandingRoute extends AppRoute {
  LandingRoute();

  late final store = LandingStore();

  @override
  String toPath() => LandingRouteConfig.basePath;

  @override
  Widget toScreen({Object? extra}) {
    return LandingPage(
      controller: LandingController(
        AppDependencies.get(),
        AppDependencies.get(),
        AppDependencies.get(),
        store: store,
      ),
    );
  }
}
