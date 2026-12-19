import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../theme/couleurs.dart';

// Zone « Prendre une photo », puis aperçu de la photo capturée
class ImagePrise extends StatefulWidget {
  // Callback : transmet la photo au widget parent
  final void Function(File image) onPhotoSelectionnee;

  const ImagePrise({super.key, required this.onPhotoSelectionnee});

  @override
  State<ImagePrise> createState() => _ImagePriseState();
}

class _ImagePriseState extends State<ImagePrise> {
  File? _photoSelectionnee;

  // Ouvre la caméra et mémorise la photo
  Future<void> _prendrePhoto() async {
    final picker = ImagePicker();
    final photo = await picker.pickImage(
      source: ImageSource.camera,
      maxWidth: 600,
    );
    // L'utilisateur a annulé la prise de photo
    if (photo == null) return;

    setState(() {
      _photoSelectionnee = File(photo.path);
    });
    widget.onPhotoSelectionnee(_photoSelectionnee!);
  }

  @override
  Widget build(BuildContext context) {
    // Pas encore de photo : grande zone cliquable
    if (_photoSelectionnee == null) {
      return InkWell(
        onTap: _prendrePhoto,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          height: 140,
          width: double.infinity,
          decoration: BoxDecoration(
            color: bleuClair,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: bleuTranslucide),
          ),
          child: const Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.camera_alt, size: 36, color: bleuPrincipal),
              SizedBox(height: 8),
              Text(
                'Prendre une photo',
                style: TextStyle(
                  color: bleuPrincipal,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      );
    }

    // Photo disponible : aperçu arrondi, un appui permet de reprendre une photo
    return GestureDetector(
      onTap: _prendrePhoto,
      child: Stack(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Image.file(
              _photoSelectionnee!,
              height: 200,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
          const Positioned(
            right: 8,
            bottom: 8,
            child: CircleAvatar(
              radius: 18,
              backgroundColor: bleuPrincipal,
              child: Icon(Icons.camera_alt, size: 18, color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }
}