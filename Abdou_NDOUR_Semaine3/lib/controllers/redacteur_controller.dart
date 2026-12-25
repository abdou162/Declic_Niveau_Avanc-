import 'package:cloud_firestore/cloud_firestore.dart';

class RedacteurController {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Stream<QuerySnapshot> get redacteursStream =>
      _firestore.collection('redacteurs').snapshots();

  Future<void> ajouterRedacteur(String nom, String specialite) async {
    try {
      await _firestore.collection('redacteurs').add({
        'nom': nom,
        'specialite': specialite,
      });
    } catch (e) {
      throw Exception('Impossible d\'ajouter le rédacteur : $e');
    }
  }

  Future<void> modifierRedacteur(
    String id,
    String nom,
    String specialite,
  ) async {
    try {
      await _firestore.collection('redacteurs').doc(id).update({
        'nom': nom,
        'specialite': specialite,
      });
    } catch (e) {
      throw Exception('Impossible de modifier le rédacteur : $e');
    }
  }

  Future<void> supprimerRedacteur(String id) async {
    try {
      await _firestore.collection('redacteurs').doc(id).delete();
    } catch (e) {
      throw Exception('Impossible de supprimer le rédacteur : $e');
    }
  }
}
