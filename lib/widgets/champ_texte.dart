// ===== FICHIER 14 / 27  A TAPER =====
// Commit : "Widget ChampTexte (champ de saisie du prototype)"
// Une fois tape : supprimer ces lignes d en-tete et le code d origine en commentaire.

// import 'package:flutter/material.dart';
//
// class ChampTexte extends StatelessWidget {
//   final String label;
//   final String? indice;
//   final TextEditingController controleur;
//   final bool motDePasse;
//   final TextInputType? clavier;
//   final String? Function(String?)? validateur;
//   final bool lectureSeule;
//   final VoidCallback? onTap;
//   final IconData? icone;
//
//   const ChampTexte({
//     super.key,
//     required this.label,
//     required this.controleur,
//     this.indice,
//     this.motDePasse = false,
//     this.clavier,
//     this.validateur,
//     this.lectureSeule = false,
//     this.onTap,
//     this.icone,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.only(bottom: 16),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Text(label, style: const TextStyle(fontWeight: FontWeight.w600)),
//           const SizedBox(height: 6),
//           TextFormField(
//             controller: controleur,
//             obscureText: motDePasse,
//             keyboardType: clavier,
//             validator: validateur,
//             readOnly: lectureSeule,
//             onTap: onTap,
//             decoration: InputDecoration(
//               hintText: indice,
//               suffixIcon: icone == null ? null : Icon(icone),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
