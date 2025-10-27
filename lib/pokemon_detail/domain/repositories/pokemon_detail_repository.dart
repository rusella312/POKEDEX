import 'package:pokecard_dex/pokemon_detail/domain/entities/pokemon_card_detail.dart';

abstract class PokemonDetailRepository {
  Future<PokemonCardDetail> getCardById({required String id});
}
