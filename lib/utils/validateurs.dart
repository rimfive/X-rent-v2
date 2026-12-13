String? validerEmail(String? t) =>
    t == null || !t.contains('@') ? 'Email invalide' : null;

// on garde seulement les chiffres avant de compter
String? validerTelephone(String? t) =>
    (t ?? '').replaceAll(RegExp(r'\D'), '').length < 10
        ? 'Au moins 10 chiffres'
        : null;
