import '../models/diffusion.dart';
import '../models/diffusion_service.dart';
import '../models/emission.dart';

class EmissionController {
  final DiffusionService _service;
  final List<Emission> _emissions = [];
  final Map<String, List<Diffusion>> _diffusions = {};

  EmissionController({DiffusionService? service})
      : _service = service ?? DiffusionService();

  // Construit les données mockées
  void loadEmissions() {
    _emissions
      ..clear()
      ..addAll(const [
        Emission(id: 'documentaires', nom: 'Documentaires', chaine: 'Radio 4', cheminImage: 'assets/images/documentaires.jpg'),
        Emission(id: 'mode', nom: 'Tendances Mode', chaine: 'Radio 3', cheminImage: 'assets/images/mode.jpg'),
        Emission(id: 'enquetes', nom: 'Enquêtes Criminelles', chaine: 'Radio 2', cheminImage: 'assets/images/enquetes.jpg'),
        Emission(id: 'foot', nom: 'Match de Foot', chaine: 'Radio 5', cheminImage: 'assets/images/foot.jpg'),
        Emission(id: 'meteo', nom: 'Streaming Météo', chaine: 'Radio 1', cheminImage: 'assets/images/meteo.jpg'),
        Emission(id: 'news', nom: 'Que des news', chaine: 'Radio 4', cheminImage: 'assets/images/news.jpg'),
      ]);
  }

  List<Emission> getEmissions() => List.unmodifiable(_emissions);

  // Pas de Navigator ici : retourne l'émission choisie, la vue navigue
  Emission onEmissionSelected(Emission emission) => emission;

  // Diffusions générées une seule fois par émission (mises en cache)
  List<Diffusion> getDiffusions(Emission emission) {
    return _diffusions.putIfAbsent(emission.id, () => _service.generer());
  }
}