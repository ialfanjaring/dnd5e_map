// Pruebas del formato de las casillas del mapa ("id+flag#grupo@zona").
// Ejecutar: flutter test test/terrains_test.dart
import 'package:flutter_test/flutter_test.dart';
import 'package:dnd5e_map/models/game_models.dart';

void main() {
  group('Terrains: leer el valor de una casilla', () {
    test('separa terreno, regla, grupo y zona', () {
      const v = 'stone+d#2@3';
      expect(Terrains.idOf(v), 'stone');
      expect(Terrains.flagOf(v), 'd');
      expect(Terrains.groupOf(v), 2);
      expect(Terrains.zoneOf(v), 3);
    });

    test('sin regla, grupo ni zona', () {
      expect(Terrains.flagOf('stone'), isNull);
      expect(Terrains.groupOf('stone'), isNull);
      expect(Terrains.zoneOf('stone'), isNull);
    });

    test('encode monta el valor', () {
      expect(Terrains.encode('stairsup', null, 4), 'stairsup#4');
      expect(Terrains.encode('stone', 'd'), 'stone+d');
    });
  });

  group('Terrains: pinceles', () {
    test('pintar terreno conserva la zona', () {
      expect(Terrains.applyBrush('stone@2', 'wood'), 'wood@2');
    });

    test('pintar zona conserva el terreno', () {
      expect(Terrains.applyBrush('stone', '@5'), 'stone@5');
    });

    test('quitar la zona (@0) deja solo el terreno', () {
      expect(Terrains.applyBrush('stone@5', '@0'), 'stone');
    });

    test('quitar la zona de una casilla vacía la deja vacía', () {
      expect(Terrains.applyBrush('@5', '@0'), isNull);
    });
  });

  group('Terrains: conexiones', () {
    test('las escaleras admiten número y son conexión', () {
      expect(Terrains.isLinkId('stairsup'), isTrue);
      expect(Terrains.isLink('stairsup#1'), isTrue);
    });

    test('una puerta solo conecta si tiene número', () {
      expect(Terrains.isLinkId('door'), isTrue);
      expect(Terrains.isLink('door'), isFalse);
      expect(Terrains.isLink('door#3'), isTrue);
    });

    test('un suelo normal no es conexión', () {
      expect(Terrains.isLink('stone#1'), isFalse);
    });
  });

  group('Scenes: tamaño de cada escena', () {
    test('sin tamaños propios usa cols y rows de la partida', () {
      final s = Scenes.sizeOf({'cols': 20, 'rows': 14}, 1);
      expect(s.cols, 20);
      expect(s.rows, 14);
    });

    test('cada escena puede medir distinto', () {
      final game = {
        'cols': 20,
        'rows': 14,
        'floorSizes': [
          {'c': 20, 'r': 14},
          {'c': 8, 'r': 6},
        ],
      };
      expect(Scenes.sizeOf(game, 1).cols, 8);
      expect(Scenes.sizeOf(game, 1).rows, 6);
    });

    test('escenas ocultas', () {
      expect(Scenes.hiddenOf({'hiddenFloors': [1, 3]}), {1, 3});
      expect(Scenes.hiddenOf({}), isEmpty);
    });
  });
}
