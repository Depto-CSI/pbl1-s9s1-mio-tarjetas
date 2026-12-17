import 'package:flutter/material.dart';
import 'package:mio_app/models/transit_card.dart';

/// A row of the card list.
class CardTile extends StatelessWidget {
  final TransitCard card;
  final bool isActive;
  final Function() onSelect;
  final Function() onRemove;

  const CardTile({
    super.key,
    required this.card,
    required this.isActive,
    required this.onSelect,
    required this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(isActive ? Icons.check_circle : Icons.credit_card),
      title: Text('Tarjeta ${card.number}'),
      subtitle: Text(card.owner),
      onTap: () => onSelect(),
      trailing: IconButton(
        icon: const Icon(Icons.delete_outline),
        onPressed: () => onRemove(),
      ),
    );
  }
}
