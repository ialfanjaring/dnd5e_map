// Pruebas de reglas sueltas: modificadores y fórmulas de dados.
// Ejecutar: flutter test test/rules_test.dart
import 'package:flutter_test/flutter_test.dart';
import 'package:dnd5e_map/models/character.dart';
import 'package:dnd5e_map/widgets/player_panels.dart';

void main() {
  group('Modificador de característica', () {
    final casos = {8: -1, 9: -1, 10: 0, 11: 0, 12: 1, 15: 2, 16: 3, 18: 4, 20: 5, 1: -5};
    casos.forEach((score, mod) {
      test('$score → $mod', () => expect(Character.modifier(score), mod));
    });

    test('signed pone el signo', () {
      expect(Character.signed(3), '+3');
      expect(Character.signed(0), '+0');
      expect(Character.signed(-1), '-1');
    });
  });

  group('parseDice (fórmulas de daño de la API)', () {
    test('2d6', () {
      final d = parseDice('2d6')!;
      expect(d.count, 2);
      expect(d.die, 'd6');
      expect(d.flat, 0);
    });

    test('1d8 + 3', () {
      final d = parseDice('1d8 + 3')!;
      expect(d.count, 1);
      expect(d.die, 'd8');
      expect(d.flat, 3);
    });

    test('1d10 + MOD usa el modificador', () {
      expect(parseDice('1d10 + MOD', mod: 4)!.flat, 4);
    });

    test('resta', () {
      expect(parseDice('1d4 - 1')!.flat, -1);
    });

    test('texto sin dados devuelve null', () {
      expect(parseDice('sin daño'), isNull);
    });
  });
}
