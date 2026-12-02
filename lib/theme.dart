
import "package:flutter/material.dart";

class PokemonTheme {
  final Color bgColor;
  final Color textColor;

  const PokemonTheme({
    required this.bgColor,
    required this.textColor,
  });

  static const Map<String, PokemonTheme> themes = {
    "normal": PokemonTheme(
      bgColor: Color(0xFFA8A878),
      textColor: Color(0xFF5D5D32),
    ),
    "fire": PokemonTheme(
      bgColor: Color(0xFFFFC7A5),
      textColor: Color(0xFFB83200),
    ),
    "water": PokemonTheme(
      bgColor: Color(0xFFB5D8FF),
      textColor: Color(0xFF1554A0),
    ),
    "electric": PokemonTheme(
      bgColor: Color(0xFFFFE8A3),
      textColor: Color(0xFF8A6200),
    ),
    "grass": PokemonTheme(
      bgColor: Color(0xFFBCE8B0),
      textColor: Color(0xFF276B22),
    ),
    "ice": PokemonTheme(
      bgColor: Color(0xFFCCF3F3),
      textColor: Color(0xFF267D83),
    ),
    "fighting": PokemonTheme(
      bgColor: Color(0xFFFFB6A6),
      textColor: Color(0xFF9E2418),
    ),
    "poison": PokemonTheme(
      bgColor: Color(0xFFE5B5E5),
      textColor: Color(0xFF702878),
    ),
    "ground": PokemonTheme(
      bgColor: Color(0xFFEBD5A5),
      textColor: Color(0xFF795323),
    ),
    "flying": PokemonTheme(
      bgColor: Color(0xFFD6CCFF),
      textColor: Color(0xFF5540A0),
    ),
    "psychic": PokemonTheme(
      bgColor: Color(0xFFFFBBD0),
      textColor: Color(0xFFAA2455),
    ),
    "bug": PokemonTheme(
      bgColor: Color(0xFFD9E88C),
      textColor: Color(0xFF596B16),
    ),
    "rock": PokemonTheme(
      bgColor: Color(0xFFE1D2A5),
      textColor: Color(0xFF76602C),
    ),
    "ghost": PokemonTheme(
      bgColor: Color(0xFFC9B8E8),
      textColor: Color(0xFF51377D),
    ),
    "dragon": PokemonTheme(
      bgColor: Color(0xFFB9B8FF),
      textColor: Color(0xFF3935A0),
    ),
    "dark": PokemonTheme(
      bgColor: Color(0xFFB8A9A0),
      textColor: Color(0xFF40332C),
    ),
    "steel": PokemonTheme(
      bgColor: Color(0xFFD5D5E5),
      textColor: Color(0xFF55556E),
    ),
    "fairy": PokemonTheme(
      bgColor: Color(0xFFFFD3E5),
      textColor: Color(0xFFA83265),
    ),
  };

  static PokemonTheme getTheme(String type) {
    return themes[type.toLowerCase()] ??
        const PokemonTheme(
          bgColor: Color(0xFFEEEEEE),
          textColor: Color(0xFF424242),
        );
  }
}
