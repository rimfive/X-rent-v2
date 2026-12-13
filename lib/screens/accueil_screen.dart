// ===== FICHIER 19 / 27  A TAPER =====
// Commit : "Écran Accueil : liste, recherche et filtre par catégorie"
// Une fois tape : supprimer ces lignes d en-tete et le code d origine en commentaire.

// import 'package:flutter/material.dart';
//
// import '../data/voitures_data.dart';
// import '../services/auth_service.dart';
// import '../theme/app_theme.dart';
// import '../widgets/carte_voiture.dart';
// import 'detail_voiture_screen.dart';
//
// class AccueilScreen extends StatefulWidget {
//   const AccueilScreen({super.key});
//
//   @override
//   State<AccueilScreen> createState() => _AccueilScreenState();
// }
//
// class _AccueilScreenState extends State<AccueilScreen> {
//   static const _categories = ['Toutes', 'SUV', 'Berline', 'Électrique'];
//   String _categorie = 'Toutes';
//   String _recherche = '';
//
//   @override
//   Widget build(BuildContext context) {
//     final u = AuthService.courant;
//     // filtre : la catégorie choisie ET le texte de recherche
//     final liste = voitures.where((v) {
//       final okCategorie = _categorie == 'Toutes' || v.categorie == _categorie;
//       final okRecherche =
//           v.nom.toLowerCase().contains(_recherche.toLowerCase());
//       return okCategorie && okRecherche;
//     }).toList();
//
//     return ListView(
//       padding: const EdgeInsets.all(24),
//       children: [
//         Row(
//           children: [
//             Expanded(
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text('Bonjour, ${u?.prenom ?? ''}',
//                       style: const TextStyle(color: AppTheme.texteSecondaire)),
//                   const Text("Quelle voiture aujourd'hui ?",
//                       style:
//                           TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
//                 ],
//               ),
//             ),
//             CircleAvatar(
//               backgroundColor: const Color(0xFFFDE8E4),
//               child: Text(u?.initiale ?? '?',
//                   style: const TextStyle(color: AppTheme.rouge)),
//             ),
//           ],
//         ),
//         const SizedBox(height: 16),
//         TextField(
//           onChanged: (t) => setState(() => _recherche = t),
//           decoration: const InputDecoration(
//             hintText: 'Rechercher une voiture',
//             prefixIcon: Icon(Icons.search),
//           ),
//         ),
//         const SizedBox(height: 14),
//         Wrap(
//           spacing: 8,
//           children: _categories
//               .map((c) => ChoiceChip(
//                     label: Text(c),
//                     selected: c == _categorie,
//                     showCheckmark: false,
//                     selectedColor: AppTheme.rouge,
//                     labelStyle: TextStyle(
//                         color: c == _categorie ? Colors.white : Colors.black),
//                     onSelected: (_) => setState(() => _categorie = c),
//                   ))
//               .toList(),
//         ),
//         const SizedBox(height: 16),
//         const Text('Populaires près de toi',
//             style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
//         const SizedBox(height: 12),
//         if (liste.isEmpty)
//           const Padding(
//             padding: EdgeInsets.all(24),
//             child: Center(child: Text('Aucune voiture ne correspond.')),
//           ),
//         ...liste.map((v) => CarteVoiture(
//               voiture: v,
//               onTap: () => Navigator.push(
//                 context,
//                 MaterialPageRoute(
//                     builder: (_) => DetailVoitureScreen(voiture: v)),
//               ),
//             )),
//       ],
//     );
//   }
// }
