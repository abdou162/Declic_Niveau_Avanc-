import 'dart:io';
import 'package:uuid/uuid.dart';

// Instance globale du générateur d'identifiants uniques
const uuid = Uuid();

// Modèle de données d'un endroit favori (aucune gestion d'état ici)
class Endroit {
  final String id;
  final String nom;
  final File image;
  final double? latitude;
  final double? longitude;
  final String? adresse;

  // id optionnel : fourni quand on relit la base, généré par uuid.v4() sinon
  Endroit({
    String? id,
    required this.nom,
    required this.image,
    this.latitude,
    this.longitude,
    this.adresse,
  }) : id = id ?? uuid.v4();

  // Vrai si les deux coordonnées GPS sont renseignées
  bool get aLocalisation => latitude != null && longitude != null;

  // Objet -> ligne SQLite (la photo est stockée sous forme de chemin)
  Map<String, Object?> toMap() {
    return {
      'id': id,
      'nom': nom,
      'image_chemin': image.path,
      'latitude': latitude,
      'longitude': longitude,
      'adresse': adresse,
    };
  }

  // Ligne SQLite -> objet
  factory Endroit.fromMap(Map<String, Object?> map) {
    return Endroit(
      id: map['id'] as String,
      nom: map['nom'] as String,
      image: File(map['image_chemin'] as String),
      latitude: (map['latitude'] as num?)?.toDouble(),
      longitude: (map['longitude'] as num?)?.toDouble(),
      adresse: map['adresse'] as String?,
    );
  }
}