import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pokecard_dex/pokemon_cards/bloc/pokemon_card_bloc.dart';

class FilterDrawer extends StatelessWidget {
  const FilterDrawer({super.key});

  static const List<String> pokemonTypes = [
    'Colorless',
    'Darkness',
    'Dragon',
    'Fairy',
    'Fighting',
    'Fire',
    'Grass',
    'Lightning',
    'Metal',
    'Psychic',
    'Water',
  ];

  @override
  Widget build(BuildContext context) {
    final activeFilters = context.watch<PokemonCardBloc>().state.activeFilters;
    return Drawer(
      child: ListView(
        children: [
          DrawerHeader(
            child: Text(
              'Filter by Type',
              style: Theme.of(context).textTheme.titleLarge,
            ),
          ),
          ...pokemonTypes.map((type) {
            return CheckboxListTile(
              title: Text(type),
              value: activeFilters.contains(type),
              onChanged: (bool? value) {
                final newFilters = Set<String>.from(activeFilters);
                if (value ?? false) {
                  newFilters.add(type);
                } else {
                  newFilters.remove(type);
                }
                context.read<PokemonCardBloc>().add(FilterChanged(newFilters));
              },
            );
          }),
        ],
      ),
    );
  }
}
