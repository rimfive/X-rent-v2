import 'package:hive_flutter/hive_flutter.dart';

import '../models/reservation.dart';

class ReservationService {
  static const _nomBoite = 'reservations';

  static Box get _boite => Hive.box(_nomBoite);

  static Future<void> init() => Hive.openBox(_nomBoite);

  static List<Reservation> toutes() =>
      _boite.values.map((m) => Reservation.fromMap(m)).toList();

  static Future<void> enregistrer(Reservation r) => _boite.put(r.id, r.toMap());

  static Future<void> supprimer(String id) => _boite.delete(id);
}
