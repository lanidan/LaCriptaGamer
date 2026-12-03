import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import '../data/game_data.dart';

class RawgService {
  static String apiKey = 'c542e67aec3a4340908f9de9e86038af';
  static const String _baseUrl = 'https://api.rawg.io/api';

  /// Busca videojuegos por término en RAWG.
  static Future<List<Juego>> searchGames(
    String query, {
    int pageSize = 12,
  }) async {
    if (query.trim().isEmpty) return [];

    try {
      final url = Uri.parse(
        '$_baseUrl/games?key=$apiKey&search=${Uri.encodeComponent(query)}&page_size=$pageSize',
      );

      final response = await http.get(url).timeout(const Duration(seconds: 8));

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final results = data['results'] as List? ?? [];

        return results
            .where(
              (item) =>
                  item is Map<String, dynamic> &&
                  _isSuitableForPublicDemo(item),
            )
            .map((item) => _mapRawgToJuego(item as Map<String, dynamic>))
            .toList();
      }
    } catch (e) {
      debugPrint('Error en RawgService.searchGames: $e');
    }

    return [];
  }

  /// Obtiene los juegos populares de RAWG.
  static Future<List<Juego>> getPopularGames({int pageSize = 12}) async {
    try {
      final url = Uri.parse(
        '$_baseUrl/games?key=$apiKey&ordering=-rating&page_size=$pageSize',
      );

      final response = await http.get(url).timeout(const Duration(seconds: 8));

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final results = data['results'] as List? ?? [];

        return results
            .where(
              (item) =>
                  item is Map<String, dynamic> &&
                  _isSuitableForPublicDemo(item),
            )
            .map((item) => _mapRawgToJuego(item as Map<String, dynamic>))
            .toList();
      }
    } catch (e) {
      debugPrint('Error en RawgService.getPopularGames: $e');
    }

    return [];
  }

  /// Excluye contenido adulto del catálogo público de demostración.
  static bool _isSuitableForPublicDemo(Map<String, dynamic> item) {
    final rating = (item['esrb_rating']?['slug'] as String? ?? '')
        .toLowerCase();

    if (rating == 'mature' || rating == 'adults-only') {
      return false;
    }

    const blockedTerms = [
      'hentai',
      'nudity',
      'sexual content',
      'sexual themes',
      'nsfw',
      'porn',
      'pornography',
      'erotic',
    ];

    final name = (item['name'] as String? ?? '').toLowerCase();

    if (blockedTerms.any((term) => name.contains(term))) {
      return false;
    }

    final tags = item['tags'] as List? ?? [];

    final tagNames = tags.map((tag) {
      if (tag is Map) {
        return (tag['name'] as String? ?? '').toLowerCase();
      }
      return '';
    });

    return !tagNames.any(
      (tag) => blockedTerms.any((term) => tag.contains(term)),
    );
  }

  /// Convierte el JSON de RAWG a nuestra entidad Juego.
  static Juego _mapRawgToJuego(Map<String, dynamic> item) {
    String genero = 'Acción';
    final genresList = item['genres'] as List?;

    if (genresList != null && genresList.isNotEmpty) {
      final names = genresList.take(2).map((g) => g['name'] as String).toList();
      genero = names.join(' · ');
    }

    String tienda = 'Steam';
    final platformsList = item['platforms'] as List?;

    if (platformsList != null && platformsList.isNotEmpty) {
      final platNames = platformsList
          .map((p) => (p['platform']?['name'] as String? ?? '').toLowerCase())
          .toList();

      if (platNames.any((p) => p.contains('playstation') || p.contains('ps'))) {
        tienda = 'PS';
      } else if (platNames.any((p) => p.contains('xbox'))) {
        tienda = 'Xbox';
      } else if (platNames.any(
        (p) => p.contains('nintendo') || p.contains('switch'),
      )) {
        tienda = 'Nintendo';
      } else if (platNames.any(
        (p) => p.contains('pc') || p.contains('steam'),
      )) {
        tienda = 'Steam';
      }
    }

    String modalidad = '1 jugador';
    final tags = item['tags'] as List?;

    if (tags != null) {
      final tagNames = tags
          .map((t) => (t['name'] as String? ?? '').toLowerCase())
          .toList();

      if (tagNames.any((t) => t.contains('co-op') || t.contains('coop'))) {
        modalidad = 'Coop';
      } else if (tagNames.any(
        (t) => t.contains('multiplayer') || t.contains('multijugador'),
      )) {
        modalidad = 'Multijugador';
      }
    }

    return Juego(
      nombre: item['name'] as String? ?? 'Desconocido',
      genero: genero,
      tienda: tienda,
      jugadores: modalidad,
      estado: 'Pendiente',
      imageUrl: item['background_image'] as String?,
      id: item['id'] as int?,
      metacritic: item['metacritic'] as int?,
    );
  }
}
