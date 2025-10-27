import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:pokecard_dex/pokemon_detail/domain/entities/pokemon_card_detail.dart';
import 'package:pokecard_dex/pokemon_detail/domain/repositories/pokemon_detail_repository.dart';

part 'pokemon_detail_event.dart';
part 'pokemon_detail_state.dart';

class PokemonDetailBloc extends Bloc<PokemonDetailEvent, PokemonDetailState> {
  PokemonDetailBloc({required PokemonDetailRepository pokemonDetailRepository})
    : _pokemonDetailRepository = pokemonDetailRepository,
      super(const PokemonDetailState()) {
    on<CardDetailFetched>(_onCardDetailFetched);
  }

  final PokemonDetailRepository _pokemonDetailRepository;

  Future<void> _onCardDetailFetched(
    CardDetailFetched event,
    Emitter<PokemonDetailState> emit,
  ) async {
    try {
      final card = await _pokemonDetailRepository.getCardById(id: event.id);
      emit(
        state.copyWith(
          status: PokemonDetailStatus.success,
          card: card,
        ),
      );
    } on Exception {
      emit(state.copyWith(status: PokemonDetailStatus.failure));
    }
  }
}
