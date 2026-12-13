// ===== FICHIER 7 / 27  A TAPER =====
// Commit : "Test du service des réservations (ajouter, modifier, supprimer)"
// Une fois tape : supprimer ces lignes d en-tete et le code d origine en commentaire.

// import 'dart:io';
//
// import 'package:x_rent/models/reservation.dart';
// import 'package:x_rent/services/reservation_service.dart';
// import 'package:flutter_test/flutter_test.dart';
// import 'package:hive/hive.dart';
//
// void main() {
//   setUpAll(() async {
//     Hive.init(Directory.systemTemp.createTempSync('xrent_test').path);
//     await ReservationService.init();
//   });
//
//   test('ajouter, modifier, supprimer une réservation', () async {
//     final r = Reservation(
//       id: 'XR-1',
//       voitureId: 'v1',
//       lieu: 'Toronto',
//       debut: DateTime(2026, 12, 15),
//       fin: DateTime(2026, 12, 18),
//       assurance: false,
//     );
//
//     await ReservationService.enregistrer(r);
//     expect(ReservationService.toutes().length, 1);
//
//     await ReservationService.enregistrer(Reservation(
//       id: 'XR-1',
//       voitureId: 'v1',
//       lieu: 'Ottawa',
//       debut: r.debut,
//       fin: r.fin,
//       assurance: true,
//     ));
//     expect(ReservationService.toutes().length, 1);
//     expect(ReservationService.toutes().first.lieu, 'Ottawa');
//
//     await ReservationService.supprimer('XR-1');
//     expect(ReservationService.toutes(), isEmpty);
//   });
// }
