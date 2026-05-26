import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class LoadingWidget extends StatelessWidget {
  const LoadingWidget({super.key, this.child});

  final Widget? child;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Shimmer.fromColors(
      baseColor: isDark ? Colors.grey.shade800 : Colors.grey.shade300,
      highlightColor: isDark ? Colors.grey.shade700 : Colors.grey.shade100,
      child: child ?? _defaultSkeleton(context),
    );
  }

  Widget _defaultSkeleton(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _bar(160, 24, context),
          const SizedBox(height: 16),
          _bar(double.infinity, 120, context),
          const SizedBox(height: 16),
          _bar(200, 20, context),
          const SizedBox(height: 12),
          _bar(double.infinity, 16, context),
          const SizedBox(height: 8),
          _bar(double.infinity, 16, context),
          const SizedBox(height: 8),
          _bar(240, 16, context),
        ],
      ),
    );
  }

  Widget _bar(double width, double height, BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(8),
      ),
    );
  }
}
