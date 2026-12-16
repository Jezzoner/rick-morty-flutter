import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/character.dart';

class ApiService {
  static const String _baseUrl = 'https://rickandmortyapi.com/api/character';

  Future<List<Character>> fetchCharacters({String? name, String? status}) async {
    final queryParams = <String, String>{};
    if (name != null && name.trim().isNotEmpty) {
      queryParams['name'] = name.trim();
    }
    if (status != null && status.isNotEmpty && status != 'All') {
      queryParams['status'] = status.toLowerCase();
    }

    final uri = Uri.parse(_baseUrl).replace(
      queryParameters: queryParams.isEmpty ? null : queryParams,
    );

    try {
      final response = await http.get(uri).timeout(const Duration(seconds: 25));

      if (response.statusCode == 200) {
        final decoded = jsonDecode(response.body) as Map<String, dynamic>;
        final results = decoded['results'] as List<dynamic>? ?? [];
        return results
            .map((item) => Character.fromJson(item as Map<String, dynamic>))
            .toList();
      } else if (response.statusCode == 404) {
        return [];
      } else {
        throw Exception('Error del servidor (HTTP ${response.statusCode})');
      }
    } catch (e) {
      throw Exception('No se pudo conectar con Rick and Morty API: $e');
    }
  }
}