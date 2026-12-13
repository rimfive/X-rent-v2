// ===== FICHIER 21 / 27  A TAPER =====
// Commit : "Écran Favoris"
// Une fois tape : supprimer ces lignes d en-tete et le code d origine en commentaire.

// import 'package:flutter/material.dart';
//
// import '../data/voitures_data.dart';
// import '../services/favoris_service.dart';
// import '../widgets/carte_voiture.dart';
// import 'detail_voiture_screen.dart';
//
// class FavorisScreen extends StatefulWidget {
//   const FavorisScreen({super.key});
//
//   @override
//   State<FavorisScreen> createState() => _FavorisScreenState();
// }
//
// class _FavorisScreenState extends State<FavorisScreen> {
//   @override
//   Widget build(BuildContext context) {
//     final ids = FavorisService.ids();
//     final liste = voitures.where((v) => ids.contains(v.id)).toList();
//
//     return Scaffold(
//       appBar: AppBar(title: const Text('Mes favoris')),
//       body: liste.isEmpty
//           ? const Center(
//               child: Padding(
//                 padding: EdgeInsets.all(24),
//                 child: Text(
//                     'Aucun favori. Touche le cœur sur la fiche d\'une voiture.',
//                     textAlign: TextAlign.center),
//               ),
//             )
//           : ListView(
//               padding: const EdgeInsets.all(24),
//               children: liste
//                   .map((v) => CarteVoiture(
//                         voiture: v,
//                         onTap: () async {
//                           await Navigator.push(
//                             context,
//                             MaterialPageRoute(
//                                 builder: (_) => DetailVoitureScreen(voiture: v)),
//                           );
//                           setState(() {});
//                         },
//                       ))
//                   .toList(),
//             ),
//     );
//   }
// }
