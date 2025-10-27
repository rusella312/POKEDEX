import 'package:flutter/material.dart';

class PokemonDetailPage extends StatelessWidget {
  const PokemonDetailPage({required this.cardId, super.key});

  final String cardId;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Card Detail')),
      body: Center(
        child: Text('Card ID: $cardId'),
      ),
    );
  }
}
