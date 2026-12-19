import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'theme/couleurs.dart';
import 'vue/endroits_interface.dart';

void main() {
  // ProviderScope : obligatoire pour que Riverpod fonctionne
  runApp(const ProviderScope(child: MonApplication()));
}

class MonApplication extends StatelessWidget {
  const MonApplication({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mes endroits préférés',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: bleuPrincipal),
        scaffoldBackgroundColor: fondApp,
        // Barre du haut bleue
        appBarTheme: const AppBarTheme(
          backgroundColor: bleuPrincipal,
          foregroundColor: Colors.white,
          centerTitle: true,
          elevation: 0,
        ),
        // Champs de saisie : fond blanc, coins arrondis, bordure bleue au focus
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: bleuPrincipal, width: 2),
          ),
        ),
        // Boutons principaux : bleus, arrondis
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: bleuPrincipal,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(vertical: 14),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),
      ),
      home: const EndroitsInterface(),
    );
  }
}