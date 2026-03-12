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
        child: Center(
          child: Text(card.name),
        ),
      ),
    );
  }
}

