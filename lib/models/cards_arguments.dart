import 'package:mio_app/models/transit_card.dart';

/// What travels between HomeScreen and CardsScreen.
class CardsArguments {
  final List<TransitCard> cards;
  final String activeNumber;

  const CardsArguments({required this.cards, required this.activeNumber});
}
