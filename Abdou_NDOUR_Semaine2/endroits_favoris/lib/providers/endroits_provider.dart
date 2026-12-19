import 'dart:io';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../modele/endroit.dart';
import '../services/base_endroits.dart';

// Gère l'état de l'application : la liste des endroits
class EndroitsNotifier extends Notifier<List<Endroit>> {
  // État initial : liste vide, puis chargement asynchrone depuis la base
  @override
  List<Endroit> build() {
    _chargerDepuisBase();
    return [];
  }

  Future<void> _chargerDepuisBase() async {
    try {
      state = await BaseEndroits.toutLire();
    } catch (_) {
      // Erreur de lecture : on garde la liste vide
    }
  }

  // Copie la photo, enregistre en base, puis ajoute EN TÊTE de la liste
  Future<void> ajouterEndroit(
    String nom,
    File image, {
    double? latitude,
    double? longitude,
    String? adresse,
  }) async {
    final imageDurable = await BaseEndroits.copierImage(image);
    final nouvelEndroit = Endroit(
      nom: nom,
      image: imageDurable,
      latitude: latitude,
      longitude: longitude,
      adresse: adresse,
    );
    await BaseEndroits.inserer(nouvelEndroit);
    // On réaffecte state avec une NOUVELLE liste pour que Riverpod détecte le changement
    state = [nouvelEndroit, ...state];
  }

  // Retire l'endroit de la base, supprime sa photo, puis met à jour la liste
  Future<void> supprimerEndroit(String id) async {
    for (final endroit in state.where((e) => e.id == id)) {
      try {
        await endroit.image.delete();
      } catch (_) {
        // Photo déjà absente : on continue
      }
    }
    await BaseEndroits.supprimer(id);
    state = state.where((endroit) => endroit.id != id).toList();
  }
}

// Provider global exposé à toute l'application
final endroitsProvider =
    NotifierProvider<EndroitsNotifier, List<Endroit>>(EndroitsNotifier.new);