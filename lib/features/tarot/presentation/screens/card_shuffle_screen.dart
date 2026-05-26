import 'dart:math';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/router/route_names.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../shared/widgets/app_button.dart';
import '../../data/tarot_card_data.dart';

class CardShuffleScreen extends StatefulWidget {
  const CardShuffleScreen({super.key, required this.spreadType});
  final String spreadType;

  @override
  State<CardShuffleScreen> createState() => _CardShuffleScreenState();
}

class _CardShuffleScreenState extends State<CardShuffleScreen>
    with TickerProviderStateMixin {
  late final AnimationController _pulseController;
  final _selectedIndices = <int>{};
  bool _isShuffling = false;

  int get _cardsNeeded => switch (widget.spreadType) {
        'single' => 1,
        'three' => 3,
        'celtic' => 10,
        _ => 1,
      };

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  var _cardBackImages = <String>[];

  void _shuffle() {
    setState(() {
      _isShuffling = true;
      _selectedIndices.clear();
    });
    Future.delayed(const Duration(milliseconds: 600), () {
      if (mounted) setState(() => _isShuffling = false);
    });
  }

  void _toggleCard(int index) {
    if (_selectedIndices.contains(index)) {
      _selectedIndices.remove(index);
    } else if (_selectedIndices.length < _cardsNeeded) {
      _selectedIndices.add(index);
    }
    setState(() {});
  }

  void _confirmSelection() {
    final rng = Random();
    // Shuffle and pick from the full 78-card deck
    final deckIndices = List.generate(78, (i) => i)..shuffle(rng);
    final selectedCards = <Map<String, String>>[];

    for (int i = 0; i < _selectedIndices.length; i++) {
      final cardIdx = deckIndices[i % 78];
      final card = tarotDeck[cardIdx];
      selectedCards.add({
        'name': card.name,
        'nameZh': card.nameZh,
        'isReversed': '${rng.nextBool()}',
        'isMajorArcana': '${card.isMajorArcana}',
        'uprightMeaning': card.uprightMeaning,
        'reversedMeaning': card.reversedMeaning,
        'keywords': card.keywords.join(', '),
        'element': card.element,
        'suit': card.suit,
      });
    }

    context.pushNamed(
      RouteNames.tarotResult,
      pathParameters: {'readingId': 'ai_generated'},
      extra: {
        'spreadType': widget.spreadType,
        'cards': selectedCards,
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cardsCount = 78;

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.spreadType == 'single' ? '抽一张牌' : '选择$_cardsNeeded张牌'),
      ),
      body: Column(
        children: [
          // Instructions
          Padding(
            padding: const EdgeInsets.all(AppSpacing.screenPadding),
            child: Text(
              '静心默想您的问题，然后选择${_cardsNeeded}张牌',
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurface.withValues(alpha: 0.6),
              ),
            ),
          ),
          // Fan layout
          Expanded(
            child: _isShuffling
                ? Center(
                    child: AnimatedBuilder(
                      animation: _pulseController,
                      builder: (_, child) => Transform.scale(
                        scale: 1 + _pulseController.value * 0.05,
                        child: child,
                      ),
                      child: Container(
                        width: 80,
                        height: 120,
                        decoration: BoxDecoration(
                          color: theme.colorScheme.primary
                              .withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Icon(Icons.auto_awesome,
                            size: 32, color: Colors.white),
                      ),
                    ),
                  )
                : GridView.builder(
                    padding: const EdgeInsets.all(AppSpacing.screenPadding),
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 4,
                      mainAxisSpacing: 8,
                      crossAxisSpacing: 8,
                      childAspectRatio: 0.7,
                    ),
                    itemCount: cardsCount,
                    itemBuilder: (context, index) {
                      final isSelected = _selectedIndices.contains(index);
                      return GestureDetector(
                        onTap: () => _toggleCard(index),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          decoration: BoxDecoration(
                            color: isSelected
                                ? theme.colorScheme.primary
                                    .withValues(alpha: 0.15)
                                : theme.colorScheme.surface,
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(
                              color: isSelected
                                  ? theme.colorScheme.primary
                                  : theme.colorScheme.onSurface
                                      .withValues(alpha: 0.1),
                              width: isSelected ? 2 : 1,
                            ),
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.style_outlined,
                                size: 24,
                                color: isSelected
                                    ? theme.colorScheme.primary
                                    : theme.colorScheme.onSurface
                                        .withValues(alpha: 0.3),
                              ),
                              if (isSelected) ...[
                                const SizedBox(height: 4),
                                Container(
                                  width: 24,
                                  height: 24,
                                  decoration: BoxDecoration(
                                    color: theme.colorScheme.primary,
                                    shape: BoxShape.circle,
                                  ),
                                  child: Center(
                                    child: Text(
                                      '${_selectedIndices.toList().indexOf(index) + 1}',
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.w600,
                                        fontSize: 12,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ],
                          ),
                        ),
                      );
                    },
                  ),
          ),
          // Action bar
          Padding(
            padding: const EdgeInsets.all(AppSpacing.screenPadding),
            child: Row(
              children: [
                Expanded(
                  child: AppButton.secondary(
                    label: '重新洗牌',
                    onPressed: _shuffle,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: AppButton.primary(
                    label: _selectedIndices.length == _cardsNeeded
                        ? '开启解读'
                        : '已选 ${_selectedIndices.length}/$_cardsNeeded',
                    onPressed: _selectedIndices.length == _cardsNeeded
                        ? _confirmSelection
                        : null,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

