import 'package:flutter/material.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../data/models/palace.dart';
import 'palace_card.dart';

class ZiweiGridWidget extends StatelessWidget {
  const ZiweiGridWidget({
    super.key,
    required this.palaces,
    this.onPalaceTap,
  });

  final List<Palace> palaces;
  final void Function(Palace palace)? onPalaceTap;

  @override
  Widget build(BuildContext context) {
    // Reorder palaces to match traditional Ziwei layout:
    // Row 0: 巳(4) 午(5) 未(6) 申(7)
    // Row 1: 辰(3)  [center]  酉(8)
    // Row 2: 卯(2)           戌(9)
    // Row 3: 寅(1) 丑(0) 子(11) 亥(10)
    //
    // Simplified: 4 rows of 4
    final sorted = List<Palace>.from(palaces)
      ..sort((a, b) => a.index.compareTo(b.index));

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.screenPadding),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Row 0: index 4,5,6,7
          Row(
            children: [
              for (final idx in [4, 5, 6, 7])
                if (idx < sorted.length)
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.all(3),
                      child: AspectRatio(
                        aspectRatio: 0.85,
                        child: PalaceCard(
                          palace: sorted[idx],
                          onTap: onPalaceTap != null
                              ? () => onPalaceTap!(sorted[idx])
                              : null,
                        ),
                      ),
                    ),
                  ),
            ],
          ),
          // Row 1: index 3, center, center, 8
          Row(
            children: [
              for (final idx in [3, -1, -1, 8])
                if (idx >= 0 && idx < sorted.length)
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.all(3),
                      child: AspectRatio(
                        aspectRatio: 0.85,
                        child: PalaceCard(
                          palace: sorted[idx],
                          onTap: onPalaceTap != null
                              ? () => onPalaceTap!(sorted[idx])
                              : null,
                        ),
                      ),
                    ),
                  )
                else
                  const Expanded(
                    child: Padding(padding: EdgeInsets.all(3), child: SizedBox()),
                  ),
            ],
          ),
          // Row 2: index 2, center, center, 9
          Row(
            children: [
              for (final idx in [2, -1, -1, 9])
                if (idx >= 0 && idx < sorted.length)
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.all(3),
                      child: AspectRatio(
                        aspectRatio: 0.85,
                        child: PalaceCard(
                          palace: sorted[idx],
                          onTap: onPalaceTap != null
                              ? () => onPalaceTap!(sorted[idx])
                              : null,
                        ),
                      ),
                    ),
                  )
                else
                  const Expanded(
                    child: Padding(padding: EdgeInsets.all(3), child: SizedBox()),
                  ),
            ],
          ),
          // Row 3: index 1, 0, 11, 10
          Row(
            children: [
              for (final idx in [1, 0, 11, 10])
                if (idx < sorted.length)
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.all(3),
                      child: AspectRatio(
                        aspectRatio: 0.85,
                        child: PalaceCard(
                          palace: sorted[idx],
                          onTap: onPalaceTap != null
                              ? () => onPalaceTap!(sorted[idx])
                              : null,
                        ),
                      ),
                    ),
                  ),
            ],
          ),
        ],
      ),
    );
  }
}
