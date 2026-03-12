import 'package:flutter/material.dart';

class CardListScreen extends StatelessWidget {
  final String setId;

  const CardListScreen({super.key, required this.setId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(setId)),
      body: const Center(
        child: Text('CardListScreen — À implémenter J4-J6'),
      ),
    );
  }
}

