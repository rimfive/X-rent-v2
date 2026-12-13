// ===== FICHIER 20 / 27  A TAPER =====
// Commit : "Écran Mes réservations : modifier et supprimer"
// Une fois tape : supprimer ces lignes d en-tete et le code d origine en commentaire.

// import 'package:flutter/material.dart';
//
// import '../data/voitures_data.dart';
// import '../models/reservation.dart';
// import '../services/reservation_service.dart';
// import '../theme/app_theme.dart';
// import '../utils/format.dart';
// import 'reservation_screen.dart';
//
// class MesReservationsScreen extends StatefulWidget {
//   const MesReservationsScreen({super.key});
//
//   @override
//   State<MesReservationsScreen> createState() => _MesReservationsScreenState();
// }
//
// class _MesReservationsScreenState extends State<MesReservationsScreen> {
//   Future<void> _modifier(Reservation r) async {
//     await Navigator.push(
//       context,
//       MaterialPageRoute(
//         builder: (_) =>
//             ReservationScreen(voiture: voitureParId(r.voitureId), existante: r),
//       ),
//     );
//     setState(() {});
//   }
//
//   Future<void> _supprimer(Reservation r) async {
//     final ok = await showDialog<bool>(
//       context: context,
//       builder: (ctx) => AlertDialog(
//         title: const Text('Annuler la réservation ?'),
//         content: Text('La réservation ${r.id} sera supprimée.'),
//         actions: [
//           TextButton(
//               onPressed: () => Navigator.pop(ctx, false),
//               child: const Text('Non')),
//           TextButton(
//               onPressed: () => Navigator.pop(ctx, true),
//               child: const Text('Oui, supprimer')),
//         ],
//       ),
//     );
//     // on supprime seulement si l'utilisateur a dit oui
//     if (ok != true) return;
//     await ReservationService.supprimer(r.id);
//     setState(() {});
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final liste = ReservationService.toutes()
//       ..sort((a, b) => a.debut.compareTo(b.debut));
//
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         const Padding(
//           padding: EdgeInsets.fromLTRB(24, 24, 24, 8),
//           child: Text('Mes réservations',
//               style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
//         ),
//         Expanded(
//           child: liste.isEmpty
//               ? const Center(child: Text("Tu n'as pas encore de réservation."))
//               : ListView.builder(
//                   padding: const EdgeInsets.symmetric(horizontal: 24),
//                   itemCount: liste.length,
//                   itemBuilder: (context, i) {
//                     final r = liste[i];
//                     final v = voitureParId(r.voitureId);
//                     return Card(
//                       elevation: 0,
//                       color: AppTheme.gris,
//                       child: ListTile(
//                         title: Text(v.nom,
//                             style: const TextStyle(fontWeight: FontWeight.w600)),
//                         subtitle: Text(
//                             '${periode(r.debut, r.fin)}\n${r.lieu} · N° ${r.id}\n'
//                             'Total : ${r.total(v.prixParJour).toStringAsFixed(0)} \$'),
//                         isThreeLine: true,
//                         trailing: Row(
//                           mainAxisSize: MainAxisSize.min,
//                           children: [
//                             IconButton(
//                                 tooltip: 'Modifier',
//                                 icon: const Icon(Icons.edit_outlined),
//                                 onPressed: () => _modifier(r)),
//                             IconButton(
//                                 tooltip: 'Supprimer',
//                                 icon: const Icon(Icons.delete_outline,
//                                     color: AppTheme.rouge),
//                                 onPressed: () => _supprimer(r)),
//                           ],
//                         ),
//                       ),
//                     );
//                   },
//                 ),
//         ),
//       ],
//     );
//   }
// }
