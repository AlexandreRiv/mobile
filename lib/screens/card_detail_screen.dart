import 'package:flutter/material.dart';

class CardDetailScreen extends StatelessWidget {
  final String cardId;

  const CardDetailScreen({super.key, required this.cardId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(cardId)),
      body: const Center(
        child: Text('CardDetailScreen — À implémenter J5-J6'),
      ),
    );
  }
}

