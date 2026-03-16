import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/cards_provider.dart';
import '../widgets/card_item_widget.dart';
import '../widgets/error_widget.dart';
import '../widgets/loading_widget.dart';
import 'card_detail_screen.dart';

class CardListScreen extends StatefulWidget {
  final String setId;

  const CardListScreen({super.key, required this.setId});

  @override
  State<CardListScreen> createState() => _CardListScreenState();
}

class _CardListScreenState extends State<CardListScreen> {
  @override
  void initState() {
    super.initState();
    // Use addPostFrameCallback to ensure context is available and avoid build errors
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<CardsProvider>().loadCards(widget.setId);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.setId)),
      body: Consumer<CardsProvider>(
        builder: (context, provider, child) {
          if (provider.status == CardsStatus.loading) {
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
            return GridView.builder(
              padding: const EdgeInsets.all(8),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2, // 2 columns
                childAspectRatio: 0.7, // Adjust based on card aspect ratio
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
                        builder: (context) =>
                            CardDetailScreen(card: card),
                      ),
                    );
                  },
                );
              },
            );
          } else {
            // Initial state or unexpected state
            return const SizedBox.shrink();
          }
        },
      ),
    );
  }
}

