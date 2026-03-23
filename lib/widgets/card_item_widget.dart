import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import '../models/card_model.dart';

class CardItemWidget extends StatelessWidget {
  final CardModel card;
  final VoidCallback? onTap;

  const CardItemWidget({super.key, required this.card, this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Card(
        clipBehavior: Clip.antiAlias, // Ensures image doesn't overflow corners
        elevation: 4,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: card.image != null
                  ? CachedNetworkImage(
                      imageUrl: card.getImageUrl(quality: 'high', extension: 'webp'),
                      fit: BoxFit.contain, // Maintain aspect ratio for card
                      placeholder: (context, url) =>
                          const Center(child: CircularProgressIndicator()),
                      errorWidget: (context, url, error) {
                        return const Center(
                            child: Icon(Icons.broken_image, size: 40));
                      },
                    )
                  : const Center(
                      child: Icon(Icons.image_not_supported, size: 40)),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(
                card.name,
                textAlign: TextAlign.center,
                style: const TextStyle(fontWeight: FontWeight.bold),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
