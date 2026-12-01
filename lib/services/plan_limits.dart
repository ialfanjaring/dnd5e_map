import '../i18n/i18n.dart';

/// Límites del plan gratuito. Las reglas de Firestore (firestore.rules)
/// aplican los mismos números, así que cambiarlos aquí no basta: hay que
/// cambiarlos también allí.
///
/// Personajes, PNJ/criaturas y mapas se guardan en «huecos» con id fijo
/// (p. ej. `<uid>_pj1` … `<uid>_pj5`): las reglas solo permiten crear esos
/// ids, de modo que el límite no se puede saltar desde fuera de la app.
/// Las partidas tienen código aleatorio, así que se apuntan en la lista
/// `games` del documento users/{uid}, que las reglas limitan a 3.
class PlanLimits {
  PlanLimits._();

  static const int characters = 5;
  static const int creatures = 20;
  static const int maps = 10;
  static const int games = 3;

  static String characterId(String uid, int n) => '${uid}_pj$n';
  static String creatureId(String uid, int n) => '${uid}_npc$n';
  static String mapId(int n) => 'm$n';

  /// Primer hueco libre (1..max) o null si están todos ocupados.
  /// [total] incluye los documentos antiguos con id aleatorio, que también
  /// cuentan para el límite aunque no ocupen hueco.
  static int? freeSlot(Set<String> usedIds, int total, int max,
      String Function(int n) idOf) {
    if (total >= max) return null;
    for (var n = 1; n <= max; n++) {
      if (!usedIds.contains(idOf(n))) return n;
    }
    return null;
  }
}

/// Se lanza al intentar crear algo por encima del límite del plan.
class LimitReachedException implements Exception {
  final String what; // texto ya traducible: 'personajes', 'mapas'…
  final int max;
  const LimitReachedException(this.what, this.max);

  @override
  String toString() =>
      '${tr('Has alcanzado el límite de')} $max ${tr(what)}. '
      '${tr('Borra alguno para crear otro.')}';
}
