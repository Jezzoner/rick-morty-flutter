import 'package:flutter_test/flutter_test.dart';
import 'package:rick_morty_flutter/models/character.dart';

void main() {
  group('Character Model Tests', () {
    test('fromJson parses valid JSON correctly', () {
      final json = {
        'id': 1,
        'name': 'Rick Sanchez',
        'status': 'Alive',
        'species': 'Human',
        'type': '',
        'gender': 'Male',
        'origin': {'name': 'Earth (C-137)'},
        'location': {'name': 'Citadel of Ricks'},
        'image': 'https://rickandmortyapi.com/api/character/avatar/1.jpeg',
        'episode': ['ep1', 'ep2'],
      };

      final character = Character.fromJson(json);

      expect(character.id, 1);
      expect(character.name, 'Rick Sanchez');
      expect(character.status, 'Alive');
      expect(character.type, 'Estándar');
      expect(character.episodeCount, 2);
    });

    test('fromJson handles missing optional fields with null safety', () {
      final character = Character.fromJson({});

      expect(character.id, 0);
      expect(character.name, 'Desconocido');
      expect(character.originName, 'Origen desconocido');
    });
  });
}