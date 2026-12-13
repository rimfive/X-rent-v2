// ===== FICHIER 16 / 27  A TAPER =====
// Commit : "Écran Confirmation avec numéro de réservation"
// Une fois tape : supprimer ces lignes d en-tete et le code d origine en commentaire.

// import 'package:flutter/material.dart';
//
// import '../models/reservation.dart';
// import '../models/voiture.dart';
// import '../theme/app_theme.dart';
// import '../utils/format.dart';
//
// class ConfirmationScreen extends StatelessWidget {
//   final Reservation reservation;
//   final Voiture voiture;
//
//   const ConfirmationScreen(
//       {super.key, required this.reservation, required this.voiture});
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: SafeArea(
//         child: Padding(
//           padding: const EdgeInsets.all(24),
//           child: Column(
//             children: [
//               const Spacer(),
//               const CircleAvatar(
//                 radius: 44,
//                 backgroundColor: Color(0xFFDCFCE7),
//                 child: Icon(Icons.check, size: 44, color: Color(0xFF16A34A)),
//               ),
//               const SizedBox(height: 16),
//               const Text('Réservation confirmée !',
//                   style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
//               const SizedBox(height: 12),
//               Text(
//                 '${voiture.nom} · ${periode(reservation.debut, reservation.fin)}',
//                 style: const TextStyle(color: AppTheme.texteSecondaire),
//                 textAlign: TextAlign.center,
//               ),
//               const SizedBox(height: 16),
//               Container(
//                 padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
//                 decoration: BoxDecoration(
//                   color: AppTheme.gris,
//                   borderRadius: BorderRadius.circular(20),
//                 ),
//                 child: Text('N° ${reservation.id}',
//                     style: const TextStyle(fontWeight: FontWeight.w600)),
//               ),
//               const Spacer(),
//               FilledButton(
//                 onPressed: () =>
//                     Navigator.popUntil(context, (route) => route.isFirst),
//                 child: const Text("Retour à l'accueil"),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
