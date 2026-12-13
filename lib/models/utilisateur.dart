// ===== FICHIER 8 / 27  A TAPER =====
// Commit : "Modèle Utilisateur"
// Une fois tape : supprimer ces lignes d en-tete et le code d origine en commentaire.

// class Utilisateur {
//   final String nom;
//   final String email;
//   final String telephone;
//   final String motDePasse;
//
//   const Utilisateur({
//     required this.nom,
//     required this.email,
//     required this.telephone,
//     required this.motDePasse,
//   });
//
//   String get initiale => nom.isEmpty ? '?' : nom[0].toUpperCase();
//
//   String get prenom => nom.split(' ').first;
//
//   Map<String, dynamic> toMap() => {
//         'nom': nom,
//         'email': email,
//         'telephone': telephone,
//         'motDePasse': motDePasse,
//       };
//
//   factory Utilisateur.fromMap(Map map) => Utilisateur(
//         nom: map['nom'],
//         email: map['email'],
//         telephone: map['telephone'],
//         motDePasse: map['motDePasse'],
//       );
// }
