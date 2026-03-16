import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/sets_provider.dart';
import '../widgets/error_widget.dart';
import '../widgets/loading_widget.dart';
import '../widgets/set_item_widget.dart';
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
            return GridView.builder(
              padding: const EdgeInsets.all(8),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 1.0,
                crossAxisSpacing: 8,
                mainAxisSpacing: 8,
              ),
              itemCount: provider.sets.length,
              itemBuilder: (context, index) {
                final set = provider.sets[index];
                return SetItemWidget(
                  set: set,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => CardListScreen(setId: set.id),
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


