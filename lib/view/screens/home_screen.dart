import 'package:flutter/material.dart';
import 'package:mio_app/models/cards_arguments.dart';
import 'package:mio_app/models/transit_card.dart';

/// Home of the app, with the active card.
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<TransitCard> _cards = const [
    TransitCard(number: '1001', owner: 'Ana'),
    TransitCard(number: '2002', owner: 'Luis'),
    TransitCard(number: '3003', owner: 'Sofía'),
  ];
  String _activeNumber = '1001';

  Future<void> _openCards() async {
    final result = await Navigator.pushNamed(
      context,
      '/cards',
      arguments: CardsArguments(cards: _cards, activeNumber: _activeNumber),
    );
    if (result is CardsArguments) {
      setState(() {
        _cards = result.cards;
        _activeNumber = result.activeNumber;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final active = _cards.firstWhere((card) => card.number == _activeNumber);
    return Scaffold(
      appBar: AppBar(
        title: Text('Tarjeta ${active.number} · ${active.owner}'),
      ),
      body: Center(
        child: FilledButton(
          onPressed: () => _openCards(),
          child: const Text('Mis tarjetas'),
        ),
      ),
    );
  }
}
