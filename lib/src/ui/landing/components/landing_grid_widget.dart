import 'package:flutter/material.dart';

class LandingGridWidget extends StatelessWidget {
  const LandingGridWidget({
    super.key,
    required this.children,
    this.minColumnWidth = 300,
    this.maxColumns = 3,
    this.spacing = 16,
  });

  final List<Widget> children;
  final double minColumnWidth;
  final int maxColumns;
  final double spacing;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final columnsThatFit = constraints.maxWidth ~/ minColumnWidth;
        final columns = columnsThatFit.clamp(1, maxColumns);

        return Column(
          spacing: spacing,
          children: [
            for (var start = 0; start < children.length; start += columns)
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: spacing,
                children: [
                  for (var i = start; i < start + columns; i++)
                    Expanded(
                      child: i < children.length
                          ? children[i]
                          : const SizedBox(),
                    ),
                ],
              ),
          ],
        );
      },
    );
  }
}
