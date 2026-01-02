import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'pages/splash_screen_page.dart';
import 'pages/accueil_page.dart';
import 'pages/mode_connexion_page.dart';
import 'pages/inscription_page.dart';
import 'pages/connexion_page.dart';
import 'pages/articles_page.dart';
import 'pages/stats_page.dart';
import 'pages/fermeture_page.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'BookHub',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: const Color(0xFF4b1d8f), // Violet foncé
        scaffoldBackgroundColor: Colors.white, // Blanc
        fontFamily: GoogleFonts.poppins().fontFamily,
        appBarTheme: AppBarTheme(
          backgroundColor: const Color(0xFF4b1d8f),
          foregroundColor: Colors.white,
          titleTextStyle: GoogleFonts.poppins(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.w600,
          ),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF9b5de5), // Violet clair
            foregroundColor: Colors.white,
            textStyle: GoogleFonts.poppins(fontWeight: FontWeight.w500),
          ),
        ),
        textTheme: GoogleFonts.poppinsTextTheme().copyWith(
          bodyLarge: GoogleFonts.poppins(color: const Color(0xFF1F2937), fontWeight: FontWeight.w400),
          bodyMedium: GoogleFonts.poppins(color: const Color(0xFF1F2937), fontWeight: FontWeight.w400),
          headlineLarge: GoogleFonts.poppins(color: const Color(0xFF1F2937), fontWeight: FontWeight.w700),
          headlineMedium: GoogleFonts.poppins(color: const Color(0xFF1F2937), fontWeight: FontWeight.w600),
        ),
      ),
      initialRoute: '/splash',
      routes: {
        '/splash': (context) => const SplashScreenPage(),
        '/': (context) => AccueilPage(),
        '/mode-connexion': (context) => ModeConnexionPage(),
        '/inscription': (context) => InscriptionPage(),
        '/connexion': (context) => ConnexionPage(),
        '/articles': (context) => ArticlesPage(),
        '/stats': (context) => StatsPage(),
        '/fermeture': (context) => FermeturePage(),
      },
    );
  }
}