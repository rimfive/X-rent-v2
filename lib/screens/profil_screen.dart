// ===== FICHIER 23 / 27  A TAPER =====
// Commit : "Écran Profil"
// Une fois tape : supprimer ces lignes d en-tete et le code d origine en commentaire.

// import 'package:flutter/material.dart';
//
// import '../services/auth_service.dart';
// import '../theme/app_theme.dart';
// import 'favoris_screen.dart';
// import 'modifier_profil_screen.dart';
//
// class ProfilScreen extends StatefulWidget {
//   const ProfilScreen({super.key});
//
//   @override
//   State<ProfilScreen> createState() => _ProfilScreenState();
// }
//
// class _ProfilScreenState extends State<ProfilScreen> {
//   Future<void> _ouvrir(Widget ecran) async {
//     await Navigator.push(context, MaterialPageRoute(builder: (_) => ecran));
//     setState(() {});
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final u = AuthService.courant;
//     if (u == null) return const SizedBox();
//
//     return ListView(
//       padding: const EdgeInsets.all(24),
//       children: [
//         const Text('Profil',
//             style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
//         const SizedBox(height: 24),
//         Center(
//           child: CircleAvatar(
//             radius: 40,
//             backgroundColor: const Color(0xFFFDE8E4),
//             child: Text(u.initiale,
//                 style: const TextStyle(fontSize: 32, color: AppTheme.rouge)),
//           ),
//         ),
//         const SizedBox(height: 12),
//         Center(
//           child: Text(u.nom,
//               style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w600)),
//         ),
//         const SizedBox(height: 24),
//         ListTile(leading: const Icon(Icons.email_outlined), title: Text(u.email)),
//         ListTile(
//             leading: const Icon(Icons.phone_outlined), title: Text(u.telephone)),
//         const Divider(),
//         ListTile(
//           leading: const Icon(Icons.edit_outlined),
//           title: const Text('Modifier le profil'),
//           trailing: const Icon(Icons.chevron_right),
//           onTap: () => _ouvrir(const ModifierProfilScreen()),
//         ),
//         ListTile(
//           leading: const Icon(Icons.favorite_border),
//           title: const Text('Mes favoris'),
//           trailing: const Icon(Icons.chevron_right),
//           onTap: () => _ouvrir(const FavorisScreen()),
//         ),
//       ],
//     );
//   }
// }
