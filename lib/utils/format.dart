const _mois = [
  'janv.', 'févr.', 'mars', 'avr.', 'mai', 'juin',
  'juil.', 'août', 'sept.', 'oct.', 'nov.', 'déc.'
];

String dateCourte(DateTime d) => '${d.day} ${_mois[d.month - 1]} ${d.year}';

String periode(DateTime debut, DateTime fin) =>
    debut.month == fin.month && debut.year == fin.year
        ? '${debut.day} au ${dateCourte(fin)}'
        : '${dateCourte(debut)} au ${dateCourte(fin)}';
