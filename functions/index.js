// Limpieza de partidas terminadas que se quedaron a medio borrar
// (por ejemplo, si el Master cerró la app justo al terminar).
// Las partidas activas NO caducan: no hay límite de tiempo.
// Requiere el plan Blaze de Firebase. Despliegue: firebase deploy --only functions
const { onSchedule } = require("firebase-functions/v2/scheduler");
const { initializeApp } = require("firebase-admin/app");
const { getFirestore, FieldValue } = require("firebase-admin/firestore");

initializeApp();

exports.cleanupEndedGames = onSchedule("every 60 minutes", async () => {
  const db = getFirestore();
  const ended = await db.collection("games").where("status", "==", "ended").get();

  for (const doc of ended.docs) {
    const masterUid = doc.get("masterUid");
    // Borra la partida y todas sus subcolecciones
    await db.recursiveDelete(doc.ref);
    // Libera el hueco en la lista de partidas del Master (límite del plan)
    if (masterUid) {
      await db.collection("users").doc(masterUid).set(
        { games: FieldValue.arrayRemove(doc.id) },
        { merge: true },
      );
    }
  }
  console.log(`Partidas terminadas borradas: ${ended.size}`);
});
