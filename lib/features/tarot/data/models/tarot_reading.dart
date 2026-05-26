import 'tarot_card.dart';

class PositionCard {
  final String position;
  final TarotCard card;
  final bool isReversed;
  final String interpretation;

  const PositionCard({
    required this.position,
    required this.card,
    this.isReversed = false,
    this.interpretation = '',
  });
}

class TarotReading {
  final String id;
  final String spreadType;
  final List<PositionCard> positions;
  final String overallInterpretation;

  const TarotReading({
    required this.id,
    required this.spreadType,
    required this.positions,
    this.overallInterpretation = '',
  });
}
