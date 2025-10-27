import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:pokecard_dex/pokemon_cards/bloc/pokemon_card_bloc.dart';
import 'package:pokecard_dex/pokemon_cards/domain/entities/pokemon_card.dart';
import 'package:pokecard_dex/pokemon_cards/domain/repositories/pokemon_card_repository.dart';

class MockPokemonCardRepository extends Mock implements PokemonCardRepository {}

void main() {
  group('PokemonCardBloc', () {
    late MockPokemonCardRepository pokemonCardRepository;

    const mockCards = [
      PokemonCard(id: '1', name: 'Pikachu', imageUrl: 'url1'),
      PokemonCard(id: '2', name: 'Charmander', imageUrl: 'url2'),
    ];

    setUp(() {
      pokemonCardRepository = MockPokemonCardRepository();
    });

    PokemonCardBloc buildBloc() {
      return PokemonCardBloc(pokemonCardRepository: pokemonCardRepository);
    }

    test('initial state is correct', () {
      expect(buildBloc().state, const PokemonCardState());
    });

    group('CardsFetched', () {
      blocTest<PokemonCardBloc, PokemonCardState>(
        'emits [success] when repository returns cards',
        build: () {
          when(
            () => pokemonCardRepository.getCards(page: 1),
          ).thenAnswer((_) async => mockCards);
          return buildBloc();
        },
        act: (bloc) => bloc.add(CardsFetched()),
        expect: () => [
          const PokemonCardState(
            status: PokemonCardStatus.success,
            cards: mockCards,
          ),
        ],
      );

      blocTest<PokemonCardBloc, PokemonCardState>(
        'emits [failure] when repository throws exception',
        build: () {
          when(
            () => pokemonCardRepository.getCards(page: 1),
          ).thenThrow(Exception());
          return buildBloc();
        },
        act: (bloc) => bloc.add(CardsFetched()),
        expect: () => [
          const PokemonCardState(status: PokemonCardStatus.failure),
        ],
      );

      blocTest<PokemonCardBloc, PokemonCardState>(
        'emits hasReachedMax when repository returns empty list',
        build: () {
          when(
            () => pokemonCardRepository.getCards(page: any(named: 'page')),
          ).thenAnswer((_) async => []);
          return buildBloc();
        },
        seed: () => const PokemonCardState(
          status: PokemonCardStatus.success,
          cards: mockCards,
        ),
        act: (bloc) => bloc.add(CardsFetched()),
        expect: () => [
          const PokemonCardState(
            status: PokemonCardStatus.success,
            cards: mockCards,
          ),
        ],
      );
    });

    group('CardsRefreshed', () {
      blocTest<PokemonCardBloc, PokemonCardState>(
        'emits [success] when repository returns cards',
        build: () {
          when(
            () => pokemonCardRepository.getCards(page: 1),
          ).thenAnswer((_) async => mockCards);
          return buildBloc();
        },
        act: (bloc) => bloc.add(CardsRefreshed()),
        expect: () => [
          const PokemonCardState(status: PokemonCardStatus.initial),
          const PokemonCardState(
            status: PokemonCardStatus.success,
            cards: mockCards,
          ),
        ],
      );

      blocTest<PokemonCardBloc, PokemonCardState>(
        'emits [failure] when repository throws exception',
        build: () {
          when(
            () => pokemonCardRepository.getCards(page: 1),
          ).thenThrow(Exception());
          return buildBloc();
        },
        act: (bloc) => bloc.add(CardsRefreshed()),
        expect: () => [
          const PokemonCardState(status: PokemonCardStatus.initial),
          const PokemonCardState(status: PokemonCardStatus.failure),
        ],
      );
    });
  });
}
