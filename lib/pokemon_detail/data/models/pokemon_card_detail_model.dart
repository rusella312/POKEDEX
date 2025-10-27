import 'package:pokecard_dex/pokemon_cards/data/models/pokemon_card_model.dart'; // for CardImagesModel
import 'package:pokecard_dex/pokemon_detail/domain/entities/pokemon_card_detail.dart';

class PokemonCardDetailModel {
  const PokemonCardDetailModel({
    required this.id,
    required this.name,
    required this.images,
    this.hp,
    this.supertype,
    this.subtype,
    this.artist,
  });

  factory PokemonCardDetailModel.fromJson(Map<String, dynamic> json) {
    return PokemonCardDetailModel(
      id: json['id'] as String,
      name: json['name'] as String,
      images: CardImagesModel.fromJson(json['images'] as Map<String, dynamic>),
      hp: json['hp'] as String?,
      supertype: json['supertype'] as String?,
      subtype: (json['subtypes'] as List<dynamic>?)?.first as String?,
      artist: json['artist'] as String?,
    );
  }

  final String id;
  final String name;
  final CardImagesModel images;
  final String? hp;
  final String? supertype;
  final String? subtype;
  final String? artist;

  PokemonCardDetail toEntity() {
    return PokemonCardDetail(
      id: id,
      name: name,
      imageUrl: images.large,
      hp: hp,
      supertype: supertype,
      subtype: subtype,
      artist: artist,
    );
  }
}
