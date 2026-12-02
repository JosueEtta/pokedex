
class PokemonResponse {
  final int count;
  final String? next;
  final String? previous;
  final List<Pokemon> results;

  PokemonResponse({
    required this.count,
    this.next,
    this.previous,
    required this.results,
  });

  factory PokemonResponse.fromJson(Map<String, dynamic> json) {
    return PokemonResponse(
      count: json['count'],
      next: json['next'],
      previous: json['previous'],
      results: (json['results'] as List)
          .map((pokemon) => Pokemon.fromJson(pokemon))
          .toList(),
    );
  }
}

class Pokemon {
  final String name;
  final String image;
  final String type;

  Pokemon({
    required this.name,
    required this.image,
    required this.type,
  });

  factory Pokemon.fromJson(Map<String, dynamic> json) {
    final id = json['id'];

    return Pokemon(
      name: json['name'],
      image: "https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/official-artwork/$id.png",
      type: (json['types'] as List)
          .first['type']['name'] as String,
    );
  }
}