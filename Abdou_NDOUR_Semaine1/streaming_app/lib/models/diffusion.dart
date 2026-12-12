class Diffusion {
  final String nom;
  final DateTime date;

  const Diffusion({required this.nom, required this.date});

  // Règle d'affichage métier : format AAAA-MM-JJ
  String get dateFormatee {
    final mois = date.month.toString().padLeft(2, '0');
    final jour = date.day.toString().padLeft(2, '0');
    return '${date.year}-$mois-$jour';
  }
}