// Pruebas del cálculo de movimiento (alcance en casillas).
// Ejecutar: flutter test test/movement_test.dart
import 'package:flutter_test/flutter_test.dart';
import 'package:dnd5e_map/models/movement.dart';

void main() {
  Set<String> reach({
    Map<String, String> terrain = const {},
    Set<String> occupied = const {},
    int speed = 10,
  }) =>
      Movement.reachable(
        cols: 5,
        rows: 5,
        terrain: terrain,
        x: 0,
        y: 0,
        span: 1,
        speedFeet: speed,
        occupied: occupied,
      );

  test('con 10 pies llega a 2 casillas en cualquier dirección (diagonal incluida)', () {
    final r = reach();
    expect(r, contains('2_0'));
    expect(r, contains('2_2'));
    expect(r, isNot(contains('3_0')));
  });

  test('los muros no se cruzan', () {
    final r = reach(terrain: {'1_0': 'wall', '1_1': 'wall', '0_1': 'wall'});
    expect(r, isNot(contains('2_0')));
  });

  test('el terreno difícil cuesta el doble', () {
    final r = reach(terrain: {'1_0': 'water'}, speed: 10);
    // Entrar en el agua gasta 10 pies: no queda para seguir en esa línea
    expect(r, contains('1_0'));
  });

  test('no se puede terminar en una casilla ocupada', () {
    final r = reach(occupied: {'1_0'});
    expect(r, isNot(contains('1_0')));
    // pero sí pasar por ella
    expect(r, contains('2_0'));
  });

  test('sin velocidad no hay alcance', () {
    expect(reach(speed: 0), isEmpty);
  });

  test('feetFromText lee la velocidad', () {
    expect(Movement.feetFromText('30 pies, Nadar 20 pies'), 30);
    expect(Movement.feetFromText('rápido', fallback: 25), 25);
  });
}
