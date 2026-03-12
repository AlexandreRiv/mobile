import 'package:flutter/material.dart';

import '../constants/api_constants.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('PokéCardex'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.catching_pokemon, size: 80),
            const SizedBox(height: 16),
            Text(
              'Extension : ${ApiConstants.defaultSetId}',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 8),
            const Text('HomeScreen — À implémenter J3-J4'),
          ],
        ),
      ),
    );
  }
}

