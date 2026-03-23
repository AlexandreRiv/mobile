import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/sets_provider.dart';
import '../widgets/error_widget.dart';
import '../widgets/loading_widget.dart';
import 'card_list_screen.dart';

class SetsListScreen extends StatefulWidget {
  const SetsListScreen({super.key});

  @override
  State<SetsListScreen> createState() => _SetsListScreenState();
}

class _SetsListScreenState extends State<SetsListScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final provider = context.read<SetsProvider>();
      if (provider.status == SetsStatus.initial) {
        provider.loadSets();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Extensions')),
      body: Consumer<SetsProvider>(
        builder: (context, provider, child) {
          if (provider.status == SetsStatus.loading) {
            return const LoadingWidget();
          } else if (provider.status == SetsStatus.error) {
            return AppErrorWidget(
              message: provider.errorMessage ?? 'Une erreur est survenue.',
              onRetry: provider.loadSets,
            );
          } else if (provider.status == SetsStatus.loaded) {
            if (provider.sets.isEmpty) {
              return const Center(child: Text('Aucune extension trouvée.'));
            }
            return ListView.separated(
              padding: const EdgeInsets.symmetric(vertical: 8),
              itemCount: provider.sets.length,
              separatorBuilder: (context, index) =>
                  const Divider(height: 1, indent: 80),
              itemBuilder: (context, index) {
                final set = provider.sets[index];
                return ListTile(
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  leading: SizedBox(
                    width: 64,
                    height: 48,
                    child: set.logo != null
                        ? CachedNetworkImage(
                            imageUrl: set.logo!,
                            fit: BoxFit.contain,
                            errorWidget: (context, url, error) =>
                                const Icon(Icons.broken_image),
                          )
                        : const Icon(Icons.catching_pokemon, size: 40),
                  ),
                  title: Text(
                    set.name,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: set.cardCount != null
                      ? Text('${set.cardCount} cartes')
                      : null,
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => CardListScreen(
                          setId: set.id,
                          setName: set.name,
                        ),
                      ),
                    );
                  },
                );
              },
            );
          } else {
            return const SizedBox.shrink();
          }
        },
      ),
    );
  }
}
