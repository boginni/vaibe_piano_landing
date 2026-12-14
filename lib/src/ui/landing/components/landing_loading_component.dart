import 'package:flutter/material.dart';

class LandingLoadingComponent extends StatelessWidget {
  const LandingLoadingComponent({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(child: CircularProgressIndicator());
  }
}
