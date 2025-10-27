import 'package:dio/dio.dart';
import 'package:pokecard_dex/pokemon_detail/data/models/pokemon_card_detail_model.dart';
import 'package:pokecard_dex/pokemon_detail/domain/entities/pokemon_card_detail.dart';
import 'package:pokecard_dex/pokemon_detail/domain/repositories/pokemon_detail_repository.dart';

class PokemonDetailRepositoryImpl implements PokemonDetailRepository {
  PokemonDetailRepositoryImpl({Dio? dio}) : _dio = dio ?? Dio();

  final Dio _dio;
  final String _baseUrl = 'https://api.pokemontcg.io/v2';

  @override
  Future<PokemonCardDetail> getCardById({required String id}) async {
    try {
      final response = await _dio.get<Map<String, dynamic>>(
        '$_baseUrl/cards/$id',
      );

      if (response.statusCode == 200 && response.data != null) {
        final result = response.data!['data'] as Map<String, dynamic>;
        final card = PokemonCardDetailModel.fromJson(result).toEntity();
        return card;
      } else {
        throw Exception('Failed to load Pokémon card');
      }
    } on DioException catch (e) {
      throw Exception('Failed to load Pokémon card: ${e.message}');
    }
  }
}
