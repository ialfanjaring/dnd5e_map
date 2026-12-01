import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../models/character.dart';
import 'plan_limits.dart';

class CharacterService {
  final CollectionReference<Map<String, dynamic>> _col =
      FirebaseFirestore.instance.collection('characters');

  String get uid => FirebaseAuth.instance.currentUser!.uid;

  /// Personajes del usuario actual (ordenados por nombre).
  Stream<List<Character>> myCharacters() {
    return _col.where('ownerUid', isEqualTo: uid).snapshots().map((snap) {
      final list = snap.docs.map(Character.fromDoc).toList();
      list.sort(
        (a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()),
      );
      return list;
    });
  }

  Future<void> save(Character c) async {
    if (c.id == null) {
      // Plan gratuito: máximo PlanLimits.characters (las reglas lo exigen)
      final mine = await _col.where('ownerUid', isEqualTo: uid).get();
      final n = PlanLimits.freeSlot(
        {for (final d in mine.docs) d.id},
        mine.docs.length,
        PlanLimits.characters,
        (i) => PlanLimits.characterId(uid, i),
      );
      if (n == null) {
        throw const LimitReachedException('personajes', PlanLimits.characters);
      }
      await _col.doc(PlanLimits.characterId(uid, n)).set(c.toMap());
    } else {
      await _col.doc(c.id).set(c.toMap());
    }
  }

  Future<void> delete(String id) => _col.doc(id).delete();
}
