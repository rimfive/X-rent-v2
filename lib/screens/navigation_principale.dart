// ===== FICHIER 24 / 27  A TAPER =====
// Commit : "Barre de navigation (Accueil, Réservations, Profil, Déconnexion)"
// Une fois tape : supprimer ces lignes d en-tete et le code d origine en commentaire.

// import 'package:flutter/material.dart';
//
// import '../services/auth_service.dart';
// import 'accueil_screen.dart';
// import 'mes_reservations_screen.dart';
// import 'profil_screen.dart';
//
// class NavigationPrincipale extends StatefulWidget {
//   const NavigationPrincipale({super.key});
//
//   @override
//   State<NavigationPrincipale> createState() => _NavigationPrincipaleState();
// }
//
// class _NavigationPrincipaleState extends State<NavigationPrincipale> {
//   int _onglet = 0;
//
//   static const _ecrans = [
//     AccueilScreen(),
//     MesReservationsScreen(),
//     ProfilScreen(),
//   ];
//
//   Future<void> _deconnexion() async {
//     final ok = await showDialog<bool>(
//       context: context,
//       builder: (ctx) => AlertDialog(
//         title: const Text('Se déconnecter ?'),
//         actions: [
//           TextButton(
//               onPressed: () => Navigator.pop(ctx, false),
//               child: const Text('Annuler')),
//           TextButton(
//               onPressed: () => Navigator.pop(ctx, true),
//               child: const Text('Déconnexion')),
//         ],
//       ),
//     );
//     if (ok != true) return;
//     await AuthService.deconnecter();
//     if (!mounted) return;
//     Navigator.pushNamedAndRemoveUntil(context, '/connexion', (_) => false);
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: SafeArea(child: _ecrans[_onglet]),
//       bottomNavigationBar: NavigationBar(
//         selectedIndex: _onglet,
//         onDestinationSelected: (i) =>
//             i == 3 ? _deconnexion() : setState(() => _onglet = i),
//         destinations: const [
//           NavigationDestination(icon: Icon(Icons.home_outlined), label: 'Accueil'),
//           NavigationDestination(
//               icon: Icon(Icons.event_note_outlined), label: 'Réservations'),
//           NavigationDestination(icon: Icon(Icons.person_outline), label: 'Profil'),
//           NavigationDestination(icon: Icon(Icons.logout), label: 'Déconnexion'),
//         ],
//       ),
//     );
//   }
// }
