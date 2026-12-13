// ===== FICHIER 4 / 27  A TAPER =====
// Commit : "Tests du modèle Reservation"
// Une fois tape : supprimer ces lignes d en-tete et le code d origine en commentaire.

// import 'package:x_rent/models/reservation.dart';
// import 'package:flutter_test/flutter_test.dart';
//
// void main() {
//   test('total avec assurance', () {
//     final r = Reservation(
//       id: 'XR-1',
//       voitureId: 'v1',
//       lieu: 'Toronto',
//       debut: DateTime(2026, 12, 15),
//       fin: DateTime(2026, 12, 18),
//       assurance: true,
//     );
//     expect(r.nbJours, 3);
//     expect(r.total(89), 312);
//   });
//
//   test('changement d\'heure', () {
//     final r = Reservation(
//       id: 'XR-3',
//       voitureId: 'v1',
//       lieu: 'Toronto',
//       debut: DateTime(2027, 3, 13),
//       fin: DateTime(2027, 3, 15),
//       assurance: false,
//     );
//     expect(r.nbJours, 2);
//   });
//
//   test('aller-retour Map', () {
//     final r = Reservation(
//       id: 'XR-2',
//       voitureId: 'v2',
//       lieu: 'Ottawa',
//       debut: DateTime(2026, 12, 1),
//       fin: DateTime(2026, 12, 1),
//       assurance: false,
//     );
//     final copie = Reservation.fromMap(r.toMap());
//     expect(copie.nbJours, 1);
//     expect(copie.lieu, 'Ottawa');
//   });
// }
