import "dart:convert";

import "package:http/http.dart" as http;

import "../models/pokedex_model.dart";

class PokemonService {
  static const String initialUrl =
      "https://pokeapi.co/api/v2/pokemon?limit=30";

  Future<PokemonResponse> fetchPokemon(String url) async {
    final response = await http.get(Uri.parse(url));

    if (response.statusCode != 200) {
      throw Exception("Failed to load Pokémon");
    }

    final data = jsonDecode(response.body);

    final newPokemonList = await Future.wait(
      (data["results"] as List).map((pokemon) async {
        final detailResponse = await http.get(
          Uri.parse(pokemon["url"]),
        );

        if (detailResponse.statusCode != 200) {
          throw Exception("Failed to load Pokémon details");
        }

        return Pokemon.fromJson(
          jsonDecode(detailResponse.body),
        );
      }),
    );

    return PokemonResponse(
      count: data["count"],
      next: data["next"],
      previous: data["previous"],
      results: newPokemonList,
    );
  }
}


class PokemonSearch {
  String getPokemonUrl(String name) {
    return "https://pokeapi.co/api/v2/pokemon/$name";
  }

  Future<Pokemon> fetchPokemon(String name) async {
    final response = await http.get(
      Uri.parse(getPokemonUrl(name)),
    );

    if (response.statusCode != 200) {
      throw Exception("Failed to load Pokémon");
    }

    final data = jsonDecode(response.body);

    return Pokemon.fromJson(data);
  }
}