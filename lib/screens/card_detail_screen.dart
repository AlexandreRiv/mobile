import 'package:flutter/material.dart';

import '../models/card_model.dart';

class CardDetailScreen extends StatelessWidget {
  final CardModel card;

  const CardDetailScreen({super.key, required this.card});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(card.name)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            if (card.image != null)
              Image.network(
                card.image!,
                height: 300,
                fit: BoxFit.contain,
              )
            else
              const Icon(Icons.image_not_supported, size: 100),
            const SizedBox(height: 24),
            Text(
              card.name,
              style: Theme.of(context).textTheme.headlineMedium,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            if (card.rarity != null)
              Text(
                'Rareté: ${card.rarity}',
                style: Theme.of(context).textTheme.titleMedium,
              ),
            const SizedBox(height: 8),
            if (card.hp != null)
              Text(
                'PV: ${card.hp}',
                style: Theme.of(context).textTheme.titleMedium,
              ),
            const SizedBox(height: 8),
            if (card.types != null && card.types!.isNotEmpty)
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                   const Text('Types: ', style: TextStyle(fontWeight: FontWeight.bold)),
                   ...card.types!.map((type) => Chip(label: Text(type))),
                ],
              ),
          ],
        ),
      ),
    );
  }
}
