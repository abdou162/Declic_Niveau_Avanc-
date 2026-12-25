import 'package:flutter/material.dart';
import 'package:test_firebase/controllers/redacteur_controller.dart';
import 'package:test_firebase/views/ajout_redacteur_page.dart';
import 'package:test_firebase/views/redacteur_info_page.dart';
import 'package:test_firebase/widgets/section_icone.dart';
import 'package:test_firebase/widgets/section_service.dart';
import 'package:test_firebase/widgets/section_texte.dart';
import 'package:test_firebase/widgets/section_titre.dart';

class PageAccueil extends StatelessWidget {
  PageAccueil({super.key});

  final RedacteurController controller = RedacteurController();

  void _ouvrir(BuildContext context, Widget page) {
    Navigator.pop(context);
    Navigator.push(context, MaterialPageRoute<void>(builder: (_) => page));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Magazine Infos'),
        backgroundColor: const Color(0xFF6B1028),
        foregroundColor: Colors.white,
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(color: Color(0xFF6B1028)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Icon(Icons.menu_book, color: Colors.white, size: 36),
                  SizedBox(height: 12),
                  Text(
                    'Magazine Infos',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Text(
                    'Gestion des rédacteurs',
                    style: TextStyle(color: Colors.white70),
                  ),
                ],
              ),
            ),
            ListTile(
              leading: const Icon(Icons.home),
              title: const Text('Accueil'),
              onTap: () => Navigator.pop(context),
            ),
            ListTile(
              leading: const Icon(Icons.person_add),
              title: const Text('Ajouter un rédacteur'),
              onTap: () =>
                  _ouvrir(context, AjoutRedacteurPage(controller: controller)),
            ),
            ListTile(
              leading: const Icon(Icons.people),
              title: const Text('Informations des rédacteurs'),
              onTap: () =>
                  _ouvrir(context, RedacteurInfoPage(controller: controller)),
            ),
          ],
        ),
      ),
      body: const SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _Couverture(),
            SectionTitre(
              titre: 'Magazine Infos',
              description:
                  'L\'actualité décryptée par celles et ceux qui l\'écrivent.',
            ),
            SectionTexte(
              texte:
                  'Magazine Infos rassemble une rédaction de journalistes spécialisés. '
                  'Depuis cet écran, la rédaction gère ses rédacteurs : ajout, consultation '
                  'en temps réel, modification et suppression. Les données sont enregistrées '
                  'dans Cloud Firestore.',
            ),
            SectionIcone(),
            SectionService(),
          ],
        ),
      ),
    );
  }
}

class _Couverture extends StatelessWidget {
  const _Couverture();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 210,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF4A0C1C), Color(0xFF6B1028), Color(0xFFC4A35A)],
        ),
      ),
      child: const Padding(
        padding: EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Text(
              'ÉDITION DU JOUR',
              style: TextStyle(
                color: Colors.white70,
                letterSpacing: 1.4,
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(height: 8),
            Text(
              'Le magazine\nde la rédaction',
              style: TextStyle(
                color: Colors.white,
                fontSize: 28,
                height: 1.1,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
