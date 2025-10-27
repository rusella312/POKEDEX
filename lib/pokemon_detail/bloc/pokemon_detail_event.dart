part of 'pokemon_detail_bloc.dart';

sealed class PokemonDetailEvent extends Equatable {
  const PokemonDetailEvent();

  @override
  List<Object> get props => [];
}

final class CardDetailFetched extends PokemonDetailEvent {
  const CardDetailFetched({required this.id});
  final String id;

  @override
  List<Object> get props => [id];
}
