// ===== FICHIER 10 / 27  A TAPER =====
// Commit : "Service des favoris avec Hive"
// Une fois tape : supprimer ces lignes d en-tete et le code d origine en commentaire.

// import 'package:hive/hive.dart';
//
// class FavorisService {
//   static Box get _boite => Hive.box('favoris');
//
//   static Future<void> init() => Hive.openBox('favoris');
//
//   static bool estFavori(String voitureId) => _boite.containsKey(voitureId);
//
//   // si la voiture est déjà en favori on l'enlève, sinon on l'ajoute
//   static Future<void> basculer(String voitureId) => estFavori(voitureId)
//       ? _boite.delete(voitureId)
//       : _boite.put(voitureId, true);
//
//   static List<String> ids() => _boite.keys.cast<String>().toList();
// }
