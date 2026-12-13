
class Reservation {
static const double prixAssuranceParJour = 15;

final String id;
final String voitureId;
final String lieu;
final DateTime debut;
final DateTime fin;
final bool assurance;

const Reservation({
    required this.id,
    required this.voitureId,
    required this.lieu,
    required this.debut,
    required this.fin,
    required this.assurance,
});

int get nbJours {
    final jours = DateTime.utc(fin.year, fin.month, fin.day)
        .difference(DateTime.utc(debut.year, debut.month, debut.day))
        .inDays;
    return jours < 1 ? 1 : jours;
}

double total(double prixParJour) =>
      nbJours * prixParJour + (assurance ? nbJours * prixAssuranceParJour : 0);

Map<String, dynamic> toMap() => {
        'id': id,
        'voitureId': voitureId,
        'lieu': lieu,
        'debut': debut.toIso8601String(),
        'fin': fin.toIso8601String(),
        'assurance': assurance,
    };

factory Reservation.fromMap(Map map) => Reservation(
        id: map['id'],
        voitureId: map['voitureId'],
        lieu: map['lieu'],
        debut: DateTime.parse(map['debut']),
        fin: DateTime.parse(map['fin']),
        assurance: map['assurance'],
    );
}
