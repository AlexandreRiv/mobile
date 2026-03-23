import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/cards_provider.dart';
import '../widgets/card_item_widget.dart';
import '../widgets/error_widget.dart';
import '../widgets/loading_widget.dart';
import 'card_detail_screen.dart';
import 'sets_list_screen.dart';

class CardListScreen extends StatefulWidget {
  final String setId;
  final String? setName;

  const CardListScreen({super.key, required this.setId, this.setName});

  @override
  State<CardListScreen> createState() => _CardListScreenState();
}

class _CardListScreenState extends State<CardListScreen> {
  @override
  void initState() {
    super.initState();
    context.read<CardsProvider>().loadCards(widget.setId);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.setName ?? widget.setId),
        actions: [
          IconButton(
            icon: const Icon(Icons.swap_horiz),
            tooltip: 'Changer d\'extension',
            onPressed: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                  builder: (context) => const SetsListScreen(),
                ),
              );
            },
          ),
        ],
      ),
      body: Consumer<CardsProvider>(
        builder: (context, provider, child) {
          if (provider.currentSetId != widget.setId ||
              provider.status == CardsStatus.loading) {
            return const LoadingWidget();
          } else if (provider.status == CardsStatus.error) {
            return AppErrorWidget(
              message: provider.errorMessage ?? 'Une erreur est survenue.',
              onRetry: () => provider.loadCards(widget.setId),
            );
          } else if (provider.status == CardsStatus.loaded) {
            if (provider.cards.isEmpty) {
              return const Center(child: Text('Aucune carte trouvée.'));
            }
            return LayoutBuilder(
              builder: (context, constraints) {
                final crossAxisCount = constraints.maxWidth < 700
                    ? 2
                    : constraints.maxWidth < 1100
                        ? 3
                        : 4;

                return GridView.builder(
                  padding: const EdgeInsets.all(8),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: crossAxisCount,
                    childAspectRatio: 0.7,
                    crossAxisSpacing: 8,
                    mainAxisSpacing: 8,
                  ),
                  itemCount: provider.cards.length,
                  itemBuilder: (context, index) {
                    final card = provider.cards[index];
                    return CardItemWidget(
                      card: card,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => CardDetailScreen(
                              cardId: card.id,
                              initialName: card.name,
                            ),
                          ),
                        );
                      },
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
