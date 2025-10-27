import 'package:pokecard_dex/pokemon_detail/domain/entities/pokemon_card_detail.dart';
import 'package:pokecard_dex/pokemon_detail/domain/repositories/pokemon_detail_repository.dart';

class FetchPokemonDetail {
  FetchPokemonDetail(this.repository);

  final PokemonDetailRepository repository;

  Future<PokemonCardDetail> call({required String id}) async {
    return repository.getCardById(id: id);
  }
}
