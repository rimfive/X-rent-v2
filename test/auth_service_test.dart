// ===== FICHIER 13 / 27  A TAPER =====
// Commit : "Tests du service utilisateur, des validateurs et des dates"
// Une fois tape : supprimer ces lignes d en-tete et le code d origine en commentaire.

// import 'dart:io';
//
// import 'package:x_rent/models/utilisateur.dart';
// import 'package:x_rent/services/auth_service.dart';
// import 'package:x_rent/utils/format.dart';
// import 'package:x_rent/utils/validateurs.dart';
// import 'package:flutter_test/flutter_test.dart';
// import 'package:hive/hive.dart';
//
// void main() {
//   setUpAll(() async {
//     Hive.init(Directory.systemTemp.createTempSync('xrent_auth').path);
//     await AuthService.init();
//   });
//
//   test('inscription, connexion, modification, déconnexion', () async {
//     const u = Utilisateur(
//         nom: 'Travis Scott', email: 'Travis@Mail.com',
//         telephone: '6135550000', motDePasse: 'secret1');
//
//     expect(await AuthService.inscrire(u), isNull);
//     expect(AuthService.courant!.prenom, 'Travis');
//     expect(await AuthService.inscrire(u), isNotNull);
//
//     await AuthService.deconnecter();
//     expect(AuthService.courant, isNull);
//
//     expect(await AuthService.connecter('travis@mail.com', 'mauvais'), isNotNull);
//     expect(await AuthService.connecter('travis@mail.com', 'secret1'), isNull);
//
//     await AuthService.modifierProfil('Travis B', '6135551111');
//     expect(AuthService.courant!.nom, 'Travis B');
//     expect(AuthService.courant!.motDePasse, 'secret1');
//   });
//
//   test('validation du téléphone et de l\'email', () {
//     expect(validerTelephone('613-555-0101'), isNull);
//     expect(validerTelephone('abcdefghij'), isNotNull);
//     expect(validerTelephone('613-555-01'), isNotNull);
//     expect(validerEmail('a@b.com'), isNull);
//     expect(validerEmail('ab.com'), isNotNull);
//   });
//
//   test('format des dates', () {
//     expect(periode(DateTime(2026, 12, 15), DateTime(2026, 12, 18)),
//         '15 au 18 déc. 2026');
//     expect(periode(DateTime(2026, 11, 30), DateTime(2026, 12, 2)),
//         '30 nov. 2026 au 2 déc. 2026');
//   });
// }
