import 'package:hive/hive.dart';

class FavorisService {
  static Box get _boite => Hive.box('favoris');

  static Future<void> init() => Hive.openBox('favoris');

  static bool estFavori(String voitureId) => _boite.containsKey(voitureId);

  static Future<void> basculer(String voitureId) => estFavori(voitureId)
      ? _boite.delete(voitureId)
      : _boite.put(voitureId, true);

  static List<String> ids() => _boite.keys.cast<String>().toList();
}
