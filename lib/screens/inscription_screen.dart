// ===== FICHIER 26 / 27  A TAPER =====
// Commit : "Écran Inscription"
// Une fois tape : supprimer ces lignes d en-tete et le code d origine en commentaire.

// import 'package:flutter/material.dart';
//
// import '../models/utilisateur.dart';
// import '../services/auth_service.dart';
// import '../theme/app_theme.dart';
// import '../utils/validateurs.dart';
// import '../widgets/champ_texte.dart';
//
// class InscriptionScreen extends StatefulWidget {
//   const InscriptionScreen({super.key});
//
//   @override
//   State<InscriptionScreen> createState() => _InscriptionScreenState();
// }
//
// class _InscriptionScreenState extends State<InscriptionScreen> {
//   final _formKey = GlobalKey<FormState>();
//   final _nom = TextEditingController();
//   final _email = TextEditingController();
//   final _tel = TextEditingController();
//   final _mdp = TextEditingController();
//
//   @override
//   void dispose() {
//     for (final c in [_nom, _email, _tel, _mdp]) {
//       c.dispose();
//     }
//     super.dispose();
//   }
//
//   Future<void> _inscrire() async {
//     if (!_formKey.currentState!.validate()) return;
//     final erreur = await AuthService.inscrire(Utilisateur(
//       nom: _nom.text,
//       email: _email.text,
//       telephone: _tel.text,
//       motDePasse: _mdp.text,
//     ));
//     if (!mounted) return;
//     if (erreur != null) {
//       ScaffoldMessenger.of(context)
//           .showSnackBar(SnackBar(content: Text(erreur)));
//       return;
//     }
//     Navigator.pushNamedAndRemoveUntil(context, '/accueil', (_) => false);
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(),
//       body: Form(
//         key: _formKey,
//         child: ListView(
//           padding: const EdgeInsets.symmetric(horizontal: 24),
//           children: [
//             const Text('Inscription',
//                 style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
//             const Text('Crée ton compte X-Rent',
//                 style: TextStyle(color: AppTheme.texteSecondaire)),
//             const SizedBox(height: 16),
//             ChampTexte(
//               label: 'Nom complet',
//               controleur: _nom,
//               validateur: (t) =>
//                   t == null || t.trim().isEmpty ? 'Le nom est obligatoire' : null,
//             ),
//             ChampTexte(
//               label: 'Email',
//               indice: 'nom@exemple.com',
//               controleur: _email,
//               clavier: TextInputType.emailAddress,
//               validateur: validerEmail,
//             ),
//             ChampTexte(
//               label: 'Téléphone',
//               controleur: _tel,
//               clavier: TextInputType.phone,
//               validateur: validerTelephone,
//             ),
//             ChampTexte(
//               label: 'Mot de passe',
//               controleur: _mdp,
//               motDePasse: true,
//               validateur: (t) =>
//                   t == null || t.length < 6 ? 'Au moins 6 caractères' : null,
//             ),
//             const SizedBox(height: 8),
//             FilledButton(onPressed: _inscrire, child: const Text("S'inscrire")),
//             const SizedBox(height: 16),
//             Row(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 const Text('Déjà un compte ?'),
//                 TextButton(
//                   onPressed: () => Navigator.pop(context),
//                   child: const Text('Se connecter'),
//                 ),
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
