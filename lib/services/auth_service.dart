// ===== FICHIER 9 / 27  A TAPER =====
// Commit : "Service utilisateur : inscription et connexion avec Hive"
// Une fois tape : supprimer ces lignes d en-tete et le code d origine en commentaire.

// import 'package:hive/hive.dart';
//
// import '../models/utilisateur.dart';
//
// class AuthService {
//   static Box get _comptes => Hive.box('utilisateurs');
//   static Box get _session => Hive.box('session');
//
//   static Future<void> init() async {
//     await Hive.openBox('utilisateurs');
//     await Hive.openBox('session');
//   }
//
//   // la boîte session garde l'email de la personne connectée
//   static Utilisateur? get courant {
//     final email = _session.get('email');
//     final map = email == null ? null : _comptes.get(email);
//     return map == null ? null : Utilisateur.fromMap(map);
//   }
//
//   static Future<String?> inscrire(Utilisateur u) async {
//     // l'email sert de clé, donc un seul compte par email
//     final email = u.email.trim().toLowerCase();
//     if (_comptes.containsKey(email)) return 'Cet email a déjà un compte.';
//     final compte = Utilisateur(
//         nom: u.nom.trim(), email: email, telephone: u.telephone.trim(),
//         motDePasse: u.motDePasse);
//     await _comptes.put(email, compte.toMap());
//     await _session.put('email', email);
//     return null;
//   }
//
//   static Future<String?> connecter(String email, String motDePasse) async {
//     final cle = email.trim().toLowerCase();
//     final map = _comptes.get(cle);
//     if (map == null || map['motDePasse'] != motDePasse) {
//       return 'Email ou mot de passe incorrect.';
//     }
//     await _session.put('email', cle);
//     return null;
//   }
//
//   static Future<void> deconnecter() => _session.delete('email');
//
//   static Future<void> modifierProfil(String nom, String telephone) async {
//     final u = courant!;
//     await _comptes.put(
//         u.email,
//         Utilisateur(
//                 nom: nom.trim(), email: u.email, telephone: telephone.trim(),
//                 motDePasse: u.motDePasse)
//             .toMap());
//   }
// }
