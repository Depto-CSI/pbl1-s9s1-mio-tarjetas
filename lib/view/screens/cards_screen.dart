import 'package:flutter/material.dart';
import 'package:mio_app/models/cards_arguments.dart';
import 'package:mio_app/models/transit_card.dart';
import 'package:mio_app/view/components/card_tile.dart';
import 'package:mio_app/view/components/new_card_form.dart';

/// The cards of the account: select, add and remove.
class CardsScreen extends StatefulWidget {
  const CardsScreen({super.key});

  @override
  State<CardsScreen> createState() => _CardsScreenState();
}

class _CardsScreenState extends State<CardsScreen> {
  List<TransitCard> _cards = [];
  String _activeNumber = '';

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_cards.isEmpty) {
      final args =
          ModalRoute.of(context)!.settings.arguments as CardsArguments;
      _cards = args.cards;
      _activeNumber = args.activeNumber;
    }
  }

  void _add(TransitCard card) {
    setState(() {
      _cards = [..._cards, card];
    });
  }

  void _remove(String number) {
    if (number == _activeNumber) {
      return;
    }
    setState(() {
      _cards = _cards.where((card) => card.number != number).toList();
    });
  }

  void _select(String number) {
    setState(() {
      _activeNumber = number;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Mis tarjetas · activa $_activeNumber'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(
              context,
              CardsArguments(cards: _cards, activeNumber: _activeNumber),
            ),
            child: const Text('Listo'),
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              children: [
                for (final card in _cards)
                  CardTile(
                    card: card,
                    isActive: card.number == _activeNumber,
                    onSelect: () => _select(card.number),
                    onRemove: () => _remove(card.number),
                  ),
              ],
            ),
          ),
          NewCardForm(onAdd: (card) => _add(card)),
        ],
      ),
    );
  }
}
