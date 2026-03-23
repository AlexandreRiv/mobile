import 'package:flutter/material.dart';

import '../constants/api_constants.dart';
import 'card_list_screen.dart';
import 'sets_list_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('PokéCardex'),
        centerTitle: true,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.catching_pokemon, size: 100, color: Colors.red),
              const SizedBox(height: 32),
              Text(
                'Bienvenue sur PokéCardex',
                style: Theme.of(context).textTheme.headlineMedium,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              Text(
                'L\'application pour consulter vos cartes Pokémon favorites.',
                style: Theme.of(context).textTheme.bodyLarge,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 48),
              ElevatedButton.icon(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const SetsListScreen(),
                    ),
                  );
                },
                icon: const Icon(Icons.list_alt),
                label: const Text('Voir toutes les extensions'),
                style: ElevatedButton.styleFrom(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                  textStyle: const TextStyle(fontSize: 16),
                ),
              ),
              const SizedBox(height: 16),
              OutlinedButton.icon(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => CardListScreen(
                        setId: ApiConstants.defaultSetId,
                      ),
                    ),
                  );
                },
                icon: const Icon(Icons.star),
                label: Text(
                    'Accès rapide : ${ApiConstants.defaultSetId}'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
