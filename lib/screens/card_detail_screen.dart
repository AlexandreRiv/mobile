import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import '../models/card_model.dart';
import '../services/api_service.dart';
import '../widgets/error_widget.dart';
import '../widgets/loading_widget.dart';

class CardDetailScreen extends StatefulWidget {
  final String cardId;
  final String? initialName;

  const CardDetailScreen({
    super.key,
    required this.cardId,
    this.initialName,
  });

  @override
  State<CardDetailScreen> createState() => _CardDetailScreenState();
}

class _CardDetailScreenState extends State<CardDetailScreen> {
  late Future<CardModel> _cardFuture;

  @override
  void initState() {
    super.initState();
    _cardFuture = ApiService.fetchCard(widget.cardId);
  }

  void _retry() {
    setState(() {
      _cardFuture = ApiService.fetchCard(widget.cardId);
    });
  }

  String _formatPrice(CardPrice price) {
    final symbol = price.unit == 'EUR' ? '€' : (price.unit ?? '');
    return '${price.average!.toStringAsFixed(2)} $symbol'.trim();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.initialName ?? widget.cardId)),
      body: FutureBuilder<CardModel>(
        future: _cardFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState != ConnectionState.done) {
            return const LoadingWidget();
          }

          if (snapshot.hasError) {
            return AppErrorWidget(
              message: 'Impossible de charger cette carte.',
              onRetry: _retry,
            );
          }

          final card = snapshot.data;
          if (card == null) {
            return AppErrorWidget(
              message: 'Carte introuvable.',
              onRetry: _retry,
            );
          }

          return Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 560),
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _CardHero(card: card),
                    const SizedBox(height: 16),
                    _DetailSection(
                      title: 'Informations',
                      child: Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          if (card.setName != null)
                            _InfoChip(
                              icon: Icons.collections_bookmark,
                              label: 'Série',
                              value: card.setName!,
                            ),
                          if (card.rarity != null)
                            _InfoChip(
                              icon: Icons.star,
                              label: 'Rareté',
                              value: card.rarity!,
                            ),
                          if (card.price?.average != null)
                            _InfoChip(
                              icon: Icons.euro,
                              label: 'Prix moyen',
                              value: _formatPrice(card.price!),
                            ),
                          if (card.illustrator != null)
                            _InfoChip(
                              icon: Icons.brush,
                              label: 'Illustrateur',
                              value: card.illustrator!,
                            ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _CardHero extends StatelessWidget {
  final CardModel card;

  const _CardHero({required this.card});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            GestureDetector(
              onTap: () {
                if (card.image != null) {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          _FullScreenImageView(imageUrl: card.image!),
                    ),
                  );
                }
              },
              child: Container(
                height: 320,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.surfaceContainerHighest,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: card.image != null && card.image!.isNotEmpty
                    ? Hero(
                        tag: card.id,
                        child: CachedNetworkImage(
                          imageUrl: card.image!,
                          fit: BoxFit.contain,
                          placeholder: (context, url) =>
                              const Center(child: CircularProgressIndicator()),
                          errorWidget: (context, url, error) {
                            return const Icon(Icons.broken_image, size: 100);
                          },
                        ),
                      )
                    : const Icon(Icons.image_not_supported, size: 100),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              card.name,
              style: Theme.of(context).textTheme.headlineSmall,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}

class _DetailSection extends StatelessWidget {
  final String title;
  final Widget child;

  const _DetailSection({required this.title, required this.child});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 1,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              title,
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 12),
            child,
          ],
        ),
      ),
    );
  }
}

class _InfoChip extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _InfoChip({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Chip(
      avatar: Icon(icon, size: 18),
      label: Text('$label : $value'),
    );
  }
}

class _FullScreenImageView extends StatelessWidget {
  final String imageUrl;

  const _FullScreenImageView({required this.imageUrl});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.close, color: Colors.white),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: Center(
        child: InteractiveViewer(
          panEnabled: true,
          boundaryMargin: const EdgeInsets.all(20),
          minScale: 0.5,
          maxScale: 4,
          child: CachedNetworkImage(
            imageUrl: imageUrl,
            fit: BoxFit.contain,
            placeholder: (context, url) =>
                const Center(child: CircularProgressIndicator()),
            errorWidget: (context, error, stackTrace) {
              return const Center(
                  child:
                      Icon(Icons.broken_image, color: Colors.white, size: 50));
            },
          ),
        ),
      ),
    );
  }
}
