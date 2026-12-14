import 'package:flutter/material.dart';

class LandingSectionWidget extends StatelessWidget {
  const LandingSectionWidget({
    super.key,
    this.color,
    this.maxWidth = 1200,
    this.verticalPadding = 64,
    required this.child,
  });

  final Color? color;
  final double maxWidth;
  final double verticalPadding;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: color ?? Colors.transparent,
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: 24,
          vertical: verticalPadding,
        ),
        child: Center(
          child: ConstrainedBox(
            constraints: BoxConstraints(maxWidth: maxWidth),
            child: child,
          ),
        ),
      ),
    );
  }
}
