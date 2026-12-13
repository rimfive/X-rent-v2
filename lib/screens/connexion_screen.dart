// ===== FICHIER 25 / 27  A TAPER =====
// Commit : "Écran Connexion"
// Une fois tape : supprimer ces lignes d en-tete et le code d origine en commentaire.

// import 'package:flutter/material.dart';
//
// import '../services/auth_service.dart';
// import '../theme/app_theme.dart';
// import '../utils/validateurs.dart';
// import '../widgets/champ_texte.dart';
//
// class ConnexionScreen extends StatefulWidget {
//   const ConnexionScreen({super.key});
//
//   @override
//   State<ConnexionScreen> createState() => _ConnexionScreenState();
// }
//
// class _ConnexionScreenState extends State<ConnexionScreen> {
//   final _formKey = GlobalKey<FormState>();
//   final _email = TextEditingController();
//   final _mdp = TextEditingController();
//
//   @override
//   void dispose() {
//     _email.dispose();
//     _mdp.dispose();
//     super.dispose();
//   }
//
//   Future<void> _connecter() async {
//     if (!_formKey.currentState!.validate()) return;
//     final erreur = await AuthService.connecter(_email.text, _mdp.text);
//     if (!mounted) return;
//     if (erreur != null) {
//       ScaffoldMessenger.of(context)
//           .showSnackBar(SnackBar(content: Text(erreur)));
//       return;
//     }
//     Navigator.pushReplacementNamed(context, '/accueil');
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: SafeArea(
//         child: Form(
//           key: _formKey,
//           child: ListView(
//             padding: const EdgeInsets.all(24),
//             children: [
//               const SizedBox(height: 40),
//               Row(children: [
//                 Container(
//                   width: 48,
//                   height: 48,
//                   alignment: Alignment.center,
//                   decoration: BoxDecoration(
//                       color: AppTheme.rouge,
//                       borderRadius: BorderRadius.circular(12)),
//                   child: const Text('X',
//                       style: TextStyle(
//                           color: Colors.white,
//                           fontSize: 24,
//                           fontWeight: FontWeight.bold)),
//                 ),
//                 const SizedBox(width: 10),
//                 const Text('X-Rent',
//                     style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
//               ]),
//               const SizedBox(height: 16),
//               const Text('Connexion',
//                   style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
//               const Text('Loue une voiture en 2 minutes',
//                   style: TextStyle(color: AppTheme.texteSecondaire)),
//               const SizedBox(height: 16),
//               ChampTexte(
//                 label: 'Email',
//                 indice: 'nom@exemple.com',
//                 controleur: _email,
//                 clavier: TextInputType.emailAddress,
//                 validateur: validerEmail,
//               ),
//               ChampTexte(
//                 label: 'Mot de passe',
//                 controleur: _mdp,
//                 motDePasse: true,
//                 validateur: (t) =>
//                     t == null || t.isEmpty ? 'Mot de passe obligatoire' : null,
//               ),
//               Align(
//                 alignment: Alignment.centerLeft,
//                 child: TextButton(
//                   onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
//                       const SnackBar(
//                           content: Text('Fonction non disponible pour le moment'))),
//                   child: const Text('Mot de passe oublié ?'),
//                 ),
//               ),
//               const SizedBox(height: 8),
//               FilledButton(onPressed: _connecter, child: const Text('Se connecter')),
//               const SizedBox(height: 24),
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   const Text('Pas de compte ?'),
//                   TextButton(
//                     onPressed: () => Navigator.pushNamed(context, '/inscription'),
//                     child: const Text("S'inscrire"),
//                   ),
//                 ],
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
