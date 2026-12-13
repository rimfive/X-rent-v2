
// Commit : "main.dart : routes, session et ouverture des boîtes Hive"
// Une fois tape : supprimer ces lignes d en-tete et le code d origine en commentaire.

import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'screens/connexion_screen.dart';
import 'screens/inscription_screen.dart';
import 'screens/navigation_principale.dart';
import 'services/auth_service.dart';
import 'services/favoris_service.dart';
import 'services/reservation_service.dart';
import 'theme/app_theme.dart';

void main() async {
    await Hive.initFlutter();
    await ReservationService.init();
    await AuthService.init();
    await FavorisService.init();
    runApp(const XRentApp());
}

class XRentApp extends StatelessWidget {
    const XRentApp({super.key});

    @override
    Widget build(BuildContext context)      return MaterialApp(       title: 'X-Rent',
    debugShowCheckedModeBanner: false,
    theme: AppTheme.theme,

    initialRoute: AuthService.courant == null ? '/connexion' : '/accueil',
    routes: {
    '/connexion': (_) => const ConnexionScreen(),
    '/inscription': (_) => const InscriptionScreen(),
        '/accueil': (_) => const NavigationPrincipale(),
    },
    );
}
}
