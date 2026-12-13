// ===== FICHIER 22 / 27  A TAPER =====
// Commit : "Écran Modifier le profil"
// Une fois tape : supprimer ces lignes d en-tete et le code d origine en commentaire.

// import 'package:flutter/material.dart';
//
// import '../services/auth_service.dart';
// import '../utils/validateurs.dart';
// import '../widgets/champ_texte.dart';
//
// class ModifierProfilScreen extends StatefulWidget {
//   const ModifierProfilScreen({super.key});
//
//   @override
//   State<ModifierProfilScreen> createState() => _ModifierProfilScreenState();
// }
//
// class _ModifierProfilScreenState extends State<ModifierProfilScreen> {
//   final _formKey = GlobalKey<FormState>();
//   final _nom = TextEditingController(text: AuthService.courant?.nom);
//   final _tel = TextEditingController(text: AuthService.courant?.telephone);
//
//   @override
//   void dispose() {
//     _nom.dispose();
//     _tel.dispose();
//     super.dispose();
//   }
//
//   Future<void> _enregistrer() async {
//     if (!_formKey.currentState!.validate()) return;
//     await AuthService.modifierProfil(_nom.text, _tel.text);
//     if (!mounted) return;
//     ScaffoldMessenger.of(context)
//         .showSnackBar(const SnackBar(content: Text('Profil mis à jour')));
//     Navigator.pop(context);
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text('Modifier le profil')),
//       body: Form(
//         key: _formKey,
//         child: ListView(
//           padding: const EdgeInsets.all(24),
//           children: [
//             ChampTexte(
//               label: 'Nom complet',
//               controleur: _nom,
//               validateur: (t) =>
//                   t == null || t.trim().isEmpty ? 'Le nom est obligatoire' : null,
//             ),
//             ChampTexte(
//               label: 'Téléphone',
//               controleur: _tel,
//               clavier: TextInputType.phone,
//               validateur: validerTelephone,
//             ),
//             const SizedBox(height: 8),
//             FilledButton(onPressed: _enregistrer, child: const Text('Enregistrer')),
//           ],
//         ),
//       ),
//     );
//   }
// }
