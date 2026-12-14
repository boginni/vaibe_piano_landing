import 'package:flutter/material.dart';

import '../../app/extensions/context_extensions.dart';
import '../components/landing_failure_component.dart';
import '../components/landing_header_component.dart';
import '../components/landing_loading_component.dart';
import '../components/landing_success_component.dart';
import '../controllers/landing_controller.dart';
import '../controllers/landing_store.dart';

class LandingPage extends StatefulWidget {
  const LandingPage({
    super.key,
    required this.controller,
  });

  final LandingController controller;

  @override
  State<LandingPage> createState() => _LandingPageState();
}

class _LandingPageState extends State<LandingPage> {
  LandingController get controller => widget.controller;

  LandingStore get store => controller.store;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) => _loadPage());
  }

  Future<void> _loadPage() => controller.init(context.locale.languageCode);

  void _scrollToSection(GlobalKey sectionKey) {
    final sectionContext = sectionKey.currentContext;

    if (sectionContext == null) {
      return;
    }

    Scrollable.ensureVisible(
      sectionContext,
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeInOutCubic,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: LandingHeaderComponent(
        onFeaturesPressed: () => _scrollToSection(store.featuresKey),
        onDownloadsPressed: () => _scrollToSection(store.downloadsKey),
        onLanguageChanged: controller.changeLanguage,
        onThemeModeChanged: controller.changeThemeMode,
      ),
      body: ValueListenableBuilder(
        valueListenable: store,
        builder: (context, state, child) {
          return switch (state) {
            LandingStoreInitialState() => const Offstage(),
            LandingStoreLoadingState() => const LandingLoadingComponent(),
            LandingStoreFailureState() => LandingFailureComponent(
              onRetry: _loadPage,
            ),
            LandingStoreSuccessState(:final landing, :final visitorPlatform) =>
              LandingSuccessComponent(
                landing: landing,
                visitorPlatform: visitorPlatform,
                scrollController: store.scrollController,
                featuresKey: store.featuresKey,
                downloadsKey: store.downloadsKey,
                onDownloadsPressed: () => _scrollToSection(store.downloadsKey),
                onUrlPressed: controller.openUrl,
              ),
          };
        },
      ),
    );
  }
}
