// ===== FICHIER 15 / 27  A TAPER =====
// Commit : "Widget CarteVoiture (carte de l'accueil)"
// Une fois tape : supprimer ces lignes d en-tete et le code d origine en commentaire.

// import 'package:flutter/material.dart';
//
// import '../models/voiture.dart';
// import '../theme/app_theme.dart';
//
// class CarteVoiture extends StatelessWidget {
//   final Voiture voiture;
//   final VoidCallback onTap;
//
//   const CarteVoiture({super.key, required this.voiture, required this.onTap});
//
//   @override
//   Widget build(BuildContext context) {
//     return Card(
//       elevation: 0,
//       margin: const EdgeInsets.only(bottom: 14),
//       color: Colors.white,
//       shape: RoundedRectangleBorder(
//         borderRadius: BorderRadius.circular(16),
//         side: const BorderSide(color: Color(0xFFE5E7EB)),
//       ),
//       child: InkWell(
//         borderRadius: BorderRadius.circular(16),
//         onTap: onTap,
//         child: Padding(
//           padding: const EdgeInsets.all(12),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Container(
//                 height: 100,
//                 decoration: BoxDecoration(
//                   color: AppTheme.gris,
//                   borderRadius: BorderRadius.circular(12),
//                 ),
//                 child: const Center(
//                   child: Icon(Icons.directions_car_outlined,
//                       size: 40, color: AppTheme.texteSecondaire),
//                 ),
//               ),
//               const SizedBox(height: 12),
//               Row(
//                 children: [
//                   Expanded(
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Text(voiture.nom,
//                             style: const TextStyle(
//                                 fontSize: 16, fontWeight: FontWeight.w600)),
//                         Text(
//                           '${voiture.categorie} · ${voiture.boite} · ${voiture.places} places',
//                           style: const TextStyle(color: AppTheme.texteSecondaire),
//                         ),
//                       ],
//                     ),
//                   ),
//                   Text('${voiture.prixParJour.toStringAsFixed(0)} \$/jour',
//                       style: const TextStyle(
//                           color: AppTheme.rouge, fontWeight: FontWeight.bold)),
//                 ],
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
