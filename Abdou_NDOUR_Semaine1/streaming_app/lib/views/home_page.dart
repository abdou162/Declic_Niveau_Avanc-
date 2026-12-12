import 'package:flutter/material.dart';
import '../controllers/emission_controller.dart';
import '../models/emission.dart';
import 'detail_page.dart';
import 'grille_emissions.dart';

class HomePage extends StatefulWidget {
  final EmissionController controller;

  const HomePage({super.key, required this.controller});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _indexSelectionne = 0;

  // La vue navigue ; le contrôleur fournit les données
  void _ouvrirDetail(Emission emission) {
    final choisie = widget.controller.onEmissionSelected(emission);
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => DetailPage(
          emission: choisie,
          diffusions: widget.controller.getDiffusions(choisie),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.amber,
        leading: IconButton(icon: const Icon(Icons.search), onPressed: () {}),
        title: const Text(
          'Vos émissions en streaming',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        actions: [
          IconButton(icon: const Icon(Icons.list), onPressed: () {}),
        ],
      ),
      body: Center(
        child: GrilleEmissions(
          emissions: widget.controller.getEmissions(),
          onTap: _ouvrirDetail,
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _indexSelectionne,
        onTap: (index) => setState(() => _indexSelectionne = index),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Accueil'),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Recherche'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profil'),
        ],
      ),
    );
  }
}