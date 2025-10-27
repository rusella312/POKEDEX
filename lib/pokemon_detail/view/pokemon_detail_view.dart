import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pokecard_dex/pokemon_detail/bloc/pokemon_detail_bloc.dart';

class PokemonDetailView extends StatelessWidget {
  const PokemonDetailView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Card Detail')),
      body: BlocBuilder<PokemonDetailBloc, PokemonDetailState>(
        builder: (context, state) {
          switch (state.status) {
            case PokemonDetailStatus.failure:
              return const Center(child: Text('Failed to fetch card detail'));
            case PokemonDetailStatus.success:
              if (state.card == null) {
                return const Center(child: Text('No card detail found'));
              }
              final card = state.card!;
              return SingleChildScrollView(
                child: Column(
                  children: [
                    Image.network(card.imageUrl),
                    Text(
                      card.name,
                      style: Theme.of(context).textTheme.headlineMedium,
                    ),
                    Text('HP: ${card.hp ?? 'N/A'}'),
                    Text('Supertype: ${card.supertype ?? 'N/A'}'),
                    Text('Subtype: ${card.subtype ?? 'N/A'}'),
                    Text('Artist: ${card.artist ?? 'N/A'}'),
                  ],
                ),
              );
            case PokemonDetailStatus.initial:
              return const Center(child: CircularProgressIndicator());
          }
        },
      ),
    );
  }
}
