import 'package:flutter/material.dart';
import 'package:test_firebase/views/rubrique_page.dart';

class SectionService extends StatelessWidget {
  const SectionService({super.key});

  static const List<_Rubrique> _rubriques = [
    _Rubrique(
      'Actualité',
      Icons.newspaper,
      Color(0xFF6B1028),
      'Les faits du jour, les enquêtes et les décryptages de la rédaction.',
    ),
    _Rubrique(
      'Culture',
      Icons.theater_comedy,
      Color(0xFF8B5E3C),
      'Cinéma, littérature, musique et scènes culturelles à suivre.',
    ),
    _Rubrique(
      'Sport',
      Icons.sports_soccer,
      Color(0xFF1F6B4A),
      'Résultats, portraits et coulisses des compétitions.',
    ),
    _Rubrique(
      'Tech',
      Icons.devices,
      Color(0xFF1B3A4B),
      'Innovation, numérique et outils qui changent le quotidien.',
    ),
    _Rubrique(
      'Société',
      Icons.groups,
      Color(0xFF5C4B8A),
      'Reportages et débats sur la vie collective.',
    ),
    _Rubrique(
      'Économie',
      Icons.trending_up,
      Color(0xFF8A6A12),
      'Marchés, entreprises et décisions qui pèsent sur le quotidien.',
    ),
  ];

  void _ouvrirRubrique(BuildContext context, _Rubrique rubrique) {
    Navigator.push(
      context,
      MaterialPageRoute<void>(
        builder: (_) => RubriquePage(
          nom: rubrique.nom,
          icone: rubrique.icone,
          couleur: rubrique.couleur,
          description: rubrique.description,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Nos rubriques',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.w700,
              color: const Color(0xFF6B1028),
            ),
          ),
          const SizedBox(height: 12),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: _rubriques.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              childAspectRatio: 0.9,
            ),
            itemBuilder: (context, index) {
              final rubrique = _rubriques[index];
              return Material(
                color: rubrique.couleur,
                borderRadius: BorderRadius.circular(12),
                child: InkWell(
                  borderRadius: BorderRadius.circular(12),
                  onTap: () => _ouvrirRubrique(context, rubrique),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(rubrique.icone, color: Colors.white, size: 32),
                      const SizedBox(height: 8),
                      Text(
                        rubrique.nom,
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

class _Rubrique {
  const _Rubrique(this.nom, this.icone, this.couleur, this.description);

  final String nom;
  final IconData icone;
  final Color couleur;
  final String description;
}
