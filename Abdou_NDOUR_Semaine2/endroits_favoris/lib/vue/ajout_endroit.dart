import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/endroits_provider.dart';
import '../theme/couleurs.dart';
import '../widgets/image_prise.dart';
import '../widgets/localisation_prise.dart';

// Formulaire d'ajout : ConsumerStatefulWidget = état local + accès à Riverpod
class AjoutEndroit extends ConsumerStatefulWidget {
  const AjoutEndroit({super.key});

  @override
  ConsumerState<AjoutEndroit> createState() => _AjoutEndroitState();
}

class _AjoutEndroitState extends ConsumerState<AjoutEndroit> {
  final _nomController = TextEditingController();
  File? _imageSelectionnee;
  double? _latitude;
  double? _longitude;
  String? _adresse;
  bool _enregistrement = false;

  // Libère le contrôleur quand la page est détruite
  @override
  void dispose() {
    _nomController.dispose();
    super.dispose();
  }

  // Callback de ImagePrise
  void _surPhotoSelectionnee(File image) {
    setState(() {
      _imageSelectionnee = image;
    });
  }

  // Callback de LocalisationPrise
  void _surLocalisationSelectionnee(double lat, double lng, String adresse) {
    setState(() {
      _latitude = lat;
      _longitude = lng;
      _adresse = adresse;
    });
  }

  // Valide, enregistre (photo + base + liste), puis ferme la page
  Future<void> _enregistrerEndroit() async {
    final nom = _nomController.text.trim();
    if (nom.isEmpty || _imageSelectionnee == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Veuillez saisir un nom et prendre une photo.'),
        ),
      );
      return;
    }

    // Bouton désactivé pendant l'enregistrement : évite un double ajout
    setState(() => _enregistrement = true);
    try {
      await ref.read(endroitsProvider.notifier).ajouterEndroit(
            nom,
            _imageSelectionnee!,
            latitude: _latitude,
            longitude: _longitude,
            adresse: _adresse,
          );
      if (!mounted) return;
      Navigator.of(context).pop();
    } catch (_) {
      if (!mounted) return;
      setState(() => _enregistrement = false);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Échec de l'enregistrement.")),
      );
    }
  }

  // Titre de section : icône + texte colorés
  Widget _titreSection(IconData icone, String texte, Color couleur) {
    return Row(
      children: [
        Icon(icone, size: 20, color: couleur),
        const SizedBox(width: 8),
        Text(
          texte,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 16,
            color: couleur,
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Ajout d'un nouvel endroit",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              controller: _nomController,
              decoration: const InputDecoration(
                labelText: "Nom de l'endroit",
                prefixIcon:
                    Icon(Icons.edit_location_alt_outlined, color: bleuPrincipal),
              ),
            ),
            const SizedBox(height: 24),
            _titreSection(
                Icons.photo_camera, 'Photo', const Color(0xFF37474F)),
            const SizedBox(height: 8),
            ImagePrise(onPhotoSelectionnee: _surPhotoSelectionnee),
            const SizedBox(height: 24),
            // Section Localisation : titre en bleu
            _titreSection(Icons.location_on, 'Localisation', bleuPrincipal),
            const SizedBox(height: 8),
            Card(
              margin: EdgeInsets.zero,
              elevation: 1.5,
              color: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: LocalisationPrise(
                  onLocalisationSelectionnee: _surLocalisationSelectionnee,
                ),
              ),
            ),
            const SizedBox(height: 28),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: _enregistrement ? null : _enregistrerEndroit,
                icon: const Icon(Icons.save),
                label: const Text("Enregistrer l'endroit"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}