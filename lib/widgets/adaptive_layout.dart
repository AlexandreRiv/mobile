import 'package:flutter/material.dart';

class AdaptiveLayout extends StatelessWidget {
  final Widget listView;
  final Widget gridView;

  const AdaptiveLayout({
    super.key,
    required this.listView,
    required this.gridView,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth < 600) {
          return listView;
        } else {
          return gridView;
        }
      },
    );
  }
}

