// ===== FICHIER 6 / 27  A TAPER =====
// Commit : "Ajout de Hive et du service des réservations"
// AVANT : dans le terminal -> flutter pub add hive hive_flutter (pubspec dans le meme commit)
// Une fois tape : supprimer ces lignes d en-tete et le code d origine en commentaire.

// import 'package:hive_flutter/hive_flutter.dart';
//
// import '../models/reservation.dart';
//
// class ReservationService {
//   static const _nomBoite = 'reservations';
//
//   static Box get _boite => Hive.box(_nomBoite);
//
//   static Future<void> init() => Hive.openBox(_nomBoite);
//
//   static List<Reservation> toutes() =>
//       _boite.values.map((m) => Reservation.fromMap(m)).toList();
//
//   // sert pour ajouter ET modifier : même id = Hive remplace l'ancienne
//   static Future<void> enregistrer(Reservation r) => _boite.put(r.id, r.toMap());
//
//   static Future<void> supprimer(String id) => _boite.delete(id);
// }
