// ===== FICHIER 17 / 27  A TAPER =====
// Commit : "Écran Réservation : formulaire, assurance, total (sert aussi à modifier)"
// Une fois tape : supprimer ces lignes d en-tete et le code d origine en commentaire.

// import 'package:flutter/material.dart';
//
// import '../models/reservation.dart';
// import '../models/voiture.dart';
// import '../services/reservation_service.dart';
// import '../theme/app_theme.dart';
// import '../utils/format.dart';
// import '../widgets/champ_texte.dart';
// import 'confirmation_screen.dart';
//
// class ReservationScreen extends StatefulWidget {
//   final Voiture voiture;
//   final Reservation? existante;
//
//   const ReservationScreen({super.key, required this.voiture, this.existante});
//
//   @override
//   State<ReservationScreen> createState() => _ReservationScreenState();
// }
//
// class _ReservationScreenState extends State<ReservationScreen> {
//   final _formKey = GlobalKey<FormState>();
//   final _lieu = TextEditingController();
//   final _debutTexte = TextEditingController();
//   final _finTexte = TextEditingController();
//   DateTime? _debut;
//   DateTime? _fin;
//   bool _assurance = false;
//
//   // le même écran sert à réserver et à modifier
//   bool get _modification => widget.existante != null;
//
//   @override
//   void initState() {
//     super.initState();
//     final r = widget.existante;
//     if (r != null) {
//       _lieu.text = r.lieu;
//       _debut = r.debut;
//       _fin = r.fin;
//       _assurance = r.assurance;
//       _debutTexte.text = dateCourte(r.debut);
//       _finTexte.text = dateCourte(r.fin);
//     }
//   }
//
//   @override
//   void dispose() {
//     _lieu.dispose();
//     _debutTexte.dispose();
//     _finTexte.dispose();
//     super.dispose();
//   }
//
//   Future<void> _choisirDate(bool debut) async {
//     final aujourdhui = DateUtils.dateOnly(DateTime.now());
//     final initiale = (debut ? _debut : _fin) ?? _debut ?? aujourdhui;
//     final premiere = initiale.isBefore(aujourdhui) ? initiale : aujourdhui;
//     final choix = await showDatePicker(
//       context: context,
//       initialDate: initiale,
//       firstDate: premiere,
//       lastDate: aujourdhui.add(const Duration(days: 365)),
//     );
//     if (choix == null) return;
//     setState(() {
//       if (debut) {
//         _debut = choix;
//         _debutTexte.text = dateCourte(choix);
//       } else {
//         _fin = choix;
//         _finTexte.text = dateCourte(choix);
//       }
//     });
//   }
//
//   Reservation _reservation() => Reservation(
//         // en modification on garde l'ancien id pour écraser la bonne réservation
//         id: widget.existante?.id ??
//             'XR-${DateTime.now().millisecondsSinceEpoch % 100000}',
//         voitureId: widget.voiture.id,
//         lieu: _lieu.text.trim(),
//         debut: _debut!,
//         fin: _fin!,
//         assurance: _assurance,
//       );
//
//   Future<void> _valider() async {
//     if (!_formKey.currentState!.validate()) return;
//     final r = _reservation();
//     await ReservationService.enregistrer(r);
//     if (!mounted) return;
//     if (_modification) {
//       ScaffoldMessenger.of(context).showSnackBar(
//           const SnackBar(content: Text('Réservation modifiée')));
//       Navigator.pop(context);
//     } else {
//       Navigator.pushReplacement(
//         context,
//         MaterialPageRoute(
//             builder: (_) =>
//                 ConfirmationScreen(reservation: r, voiture: widget.voiture)),
//       );
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final v = widget.voiture;
//     final datesOk = _debut != null && _fin != null && !_fin!.isBefore(_debut!);
//     final r = datesOk ? _reservation() : null;
//
//     return Scaffold(
//       appBar: AppBar(
//           title: Text(_modification ? 'Modifier la réservation' : 'Réservation')),
//       body: Form(
//         key: _formKey,
//         child: ListView(
//           padding: const EdgeInsets.all(24),
//           children: [
//             Container(
//               padding: const EdgeInsets.all(12),
//               margin: const EdgeInsets.only(bottom: 20),
//               decoration: BoxDecoration(
//                   color: AppTheme.gris, borderRadius: BorderRadius.circular(12)),
//               child: Row(children: [
//                 const Icon(Icons.directions_car_outlined, size: 36),
//                 const SizedBox(width: 12),
//                 Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
//                   Text(v.nom, style: const TextStyle(fontWeight: FontWeight.w600)),
//                   Text('${v.prixParJour.toStringAsFixed(0)} \$/jour',
//                       style: const TextStyle(color: AppTheme.texteSecondaire)),
//                 ]),
//               ]),
//             ),
//             ChampTexte(
//               label: 'Lieu de prise en charge',
//               indice: 'Ex. Aéroport Pearson',
//               controleur: _lieu,
//               validateur: (t) =>
//                   t == null || t.trim().isEmpty ? 'Indique un lieu' : null,
//             ),
//             ChampTexte(
//               label: 'Date de début',
//               indice: 'Choisir une date',
//               controleur: _debutTexte,
//               lectureSeule: true,
//               icone: Icons.calendar_today,
//               onTap: () => _choisirDate(true),
//               validateur: (_) => _debut == null ? 'Choisis une date' : null,
//             ),
//             ChampTexte(
//               label: 'Date de fin',
//               indice: 'Choisir une date',
//               controleur: _finTexte,
//               lectureSeule: true,
//               icone: Icons.calendar_today,
//               onTap: () => _choisirDate(false),
//               validateur: (_) {
//                 if (_fin == null) return 'Choisis une date';
//                 if (_debut != null && _fin!.isBefore(_debut!)) {
//                   return 'La fin doit être après le début';
//                 }
//                 return null;
//               },
//             ),
//             CheckboxListTile(
//               contentPadding: EdgeInsets.zero,
//               controlAffinity: ListTileControlAffinity.leading,
//               value: _assurance,
//               onChanged: (val) => setState(() => _assurance = val ?? false),
//               title: Text(
//                   'Assurance tous risques (+${Reservation.prixAssuranceParJour.toStringAsFixed(0)} \$/jour)'),
//             ),
//             if (r != null) ...[
//               const Divider(height: 24),
//               _ligne('${r.nbJours} jours × ${v.prixParJour.toStringAsFixed(0)} \$',
//                   r.nbJours * v.prixParJour),
//               if (_assurance)
//                 _ligne('Assurance', r.nbJours * Reservation.prixAssuranceParJour),
//               _ligne('Total', r.total(v.prixParJour), gras: true),
//             ],
//             const SizedBox(height: 24),
//             FilledButton(
//               onPressed: _valider,
//               child: Text(_modification
//                   ? 'Enregistrer les modifications'
//                   : 'Confirmer la réservation'),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   Widget _ligne(String texte, double montant, {bool gras = false}) {
//     final style = TextStyle(fontWeight: gras ? FontWeight.bold : FontWeight.normal);
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 4),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           Text(texte, style: style),
//           Text('${montant.toStringAsFixed(0)} \$', style: style),
//         ],
//       ),
//     );
//   }
// }
