import 'package:equatable/equatable.dart';

class PokemonCardDetail extends Equatable {
  const PokemonCardDetail({
    required this.id,
    required this.name,
    required this.imageUrl,
    this.hp,
    this.supertype,
    this.subtype,
    this.artist,
  });

  final String id;
  final String name;
  final String imageUrl;
  final String? hp;
  final String? supertype;
  final String? subtype;
  final String? artist;

  @override
  List<Object?> get props => [
    id,
    name,
    imageUrl,
    hp,
    supertype,
    subtype,
    artist,
  ];
}
