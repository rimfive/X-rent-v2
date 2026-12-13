// ===== FICHIER 18 / 27  A TAPER =====
// Commit : "Écran Détail voiture avec bouton favori"
// Une fois tape : supprimer ces lignes d en-tete et le code d origine en commentaire.

// import 'package:flutter/material.dart';
//
// import '../models/voiture.dart';
// import '../services/favoris_service.dart';
// import '../theme/app_theme.dart';
// import 'reservation_screen.dart';
//
// class DetailVoitureScreen extends StatefulWidget {
//   final Voiture voiture;
//
//   const DetailVoitureScreen({super.key, required this.voiture});
//
//   @override
//   State<DetailVoitureScreen> createState() => _DetailVoitureScreenState();
// }
//
// class _DetailVoitureScreenState extends State<DetailVoitureScreen> {
//   @override
//   Widget build(BuildContext context) {
//     final v = widget.voiture;
//     final favori = FavorisService.estFavori(v.id);
//
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Détail'),
//         actions: [
//           IconButton(
//             tooltip: favori ? 'Retirer des favoris' : 'Ajouter aux favoris',
//             icon: Icon(favori ? Icons.favorite : Icons.favorite_border,
//                 color: AppTheme.rouge),
//             onPressed: () async {
//               await FavorisService.basculer(v.id);
//               setState(() {});
//             },
//           ),
//         ],
//       ),
//       body: ListView(
//         padding: const EdgeInsets.all(24),
//         children: [
//           Container(
//             height: 210,
//             decoration: BoxDecoration(
//                 color: AppTheme.gris, borderRadius: BorderRadius.circular(16)),
//             child: const Icon(Icons.directions_car_outlined,
//                 size: 72, color: AppTheme.texteSecondaire),
//           ),
//           const SizedBox(height: 16),
//           Row(
//             children: [
//               Expanded(
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(v.nom,
//                         style: const TextStyle(
//                             fontSize: 22, fontWeight: FontWeight.bold)),
//                     Text('★ ${v.note} · ${v.nbLocations} locations',
//                         style: const TextStyle(color: AppTheme.texteSecondaire)),
//                   ],
//                 ),
//               ),
//               Text('${v.prixParJour.toStringAsFixed(0)} \$/jour',
//                   style: const TextStyle(
//                       fontSize: 18,
//                       color: AppTheme.rouge,
//                       fontWeight: FontWeight.bold)),
//             ],
//           ),
//           const SizedBox(height: 16),
//           Wrap(
//             spacing: 8,
//             runSpacing: 8,
//             children: [
//               '${v.places} places',
//               v.boite,
//               v.carburant,
//               'Clim',
//             ].map((t) => Chip(label: Text(t))).toList(),
//           ),
//           const SizedBox(height: 16),
//           const Text('Description',
//               style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
//           const SizedBox(height: 8),
//           Text(v.description),
//         ],
//       ),
//       bottomNavigationBar: SafeArea(
//         child: Padding(
//           padding: const EdgeInsets.all(24),
//           child: FilledButton(
//             onPressed: () => Navigator.push(
//               context,
//               MaterialPageRoute(builder: (_) => ReservationScreen(voiture: v)),
//             ),
//             child: const Text('Réserver'),
//           ),
//         ),
//       ),
//     );
//   }
// }
