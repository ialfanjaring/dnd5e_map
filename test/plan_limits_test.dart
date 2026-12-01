import 'package:flutter_test/flutter_test.dart';
import 'package:dnd5e_map/services/plan_limits.dart';

void main() {
  group('PlanLimits: huecos del plan gratuito', () {
    String pj(int n) => PlanLimits.characterId('u1', n);

    test('sin personajes se usa el primer hueco', () {
      expect(PlanLimits.freeSlot({}, 0, PlanLimits.characters, pj), 1);
    });

    test('se rellena el primer hueco libre', () {
      expect(
        PlanLimits.freeSlot({pj(1), pj(2), pj(4)}, 3, PlanLimits.characters, pj),
        3,
      );
    });

    test('con 5 personajes no hay hueco', () {
      final all = {for (var i = 1; i <= 5; i++) pj(i)};
      expect(PlanLimits.freeSlot(all, 5, PlanLimits.characters, pj), isNull);
    });

    test('los documentos antiguos con id aleatorio también cuentan', () {
      expect(
        PlanLimits.freeSlot({'viejo1', 'viejo2', 'viejo3', 'viejo4', 'viejo5'}, 5,
            PlanLimits.characters, pj),
        isNull,
      );
    });

    test('los límites coinciden con las reglas de Firestore', () {
      expect(PlanLimits.characters, 5);
      expect(PlanLimits.creatures, 20);
      expect(PlanLimits.maps, 10);
      expect(PlanLimits.games, 3);
      expect(PlanLimits.creatureId('u1', 20), 'u1_npc20');
      expect(PlanLimits.mapId(10), 'm10');
    });
  });
}
