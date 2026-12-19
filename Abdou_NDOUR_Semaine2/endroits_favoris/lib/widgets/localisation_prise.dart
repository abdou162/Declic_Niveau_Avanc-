import 'package:flutter/material.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import '../theme/couleurs.dart';

// Obtient la position GPS et l'affiche sur une mini-carte
class LocalisationPrise extends StatefulWidget {
  // Callback : transmet latitude, longitude et adresse au widget parent
  final void Function(double lat, double lng, String adresse)
      onLocalisationSelectionnee;

  const LocalisationPrise({super.key, required this.onLocalisationSelectionnee});

  @override
  State<LocalisationPrise> createState() => _LocalisationPriseState();
}

class _LocalisationPriseState extends State<LocalisationPrise> {
  double? _latitude;
  double? _longitude;
  String? _adresse;
  bool _chargement = false;

  void _afficherMessage(String message) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
  }

  Future<void> _obtenirLocalisation() async {
    setState(() => _chargement = true);
    try {
      // 1. Le GPS du téléphone doit être activé
      if (!await Geolocator.isLocationServiceEnabled()) {
        _afficherMessage('Activez la localisation (GPS) du téléphone.');
        return;
      }

      // 2. Vérifier / demander la permission
      var permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }
      if (permission == LocationPermission.denied ||
          permission == LocationPermission.deniedForever) {
        _afficherMessage('Permission de localisation refusée.');
        return;
      }

      // 3. Position GPS
      final position = await Geolocator.getCurrentPosition();

      // 4. Adresse lisible (si le service échoue, on garde les coordonnées)
      String adresse =
          '${position.latitude.toStringAsFixed(4)}, ${position.longitude.toStringAsFixed(4)}';
      try {
        final placemarks = await placemarkFromCoordinates(
          position.latitude,
          position.longitude,
        );
        if (placemarks.isNotEmpty) {
          final p = placemarks.first;
          final texte = [p.locality, p.country]
              .where((s) => s != null && s.isNotEmpty)
              .join(', ');
          if (texte.isNotEmpty) adresse = texte;
        }
      } catch (_) {
        // Pas de réseau ou service indisponible : on garde les coordonnées
      }

      if (!mounted) return;
      setState(() {
        _latitude = position.latitude;
        _longitude = position.longitude;
        _adresse = adresse;
      });
      widget.onLocalisationSelectionnee(
          position.latitude, position.longitude, adresse);
    } catch (_) {
      _afficherMessage("Impossible d'obtenir la localisation.");
    } finally {
      // Toujours arrêter l'indicateur de chargement
      if (mounted) setState(() => _chargement = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    // En cours de récupération : indicateur bleu
    if (_chargement) {
      return const Center(
        child: Padding(
          padding: EdgeInsets.all(16),
          child: CircularProgressIndicator(color: bleuPrincipal),
        ),
      );
    }

    // Position disponible : mini-carte encadrée de bleu + adresse
    if (_latitude != null && _longitude != null) {
      final position = LatLng(_latitude!, _longitude!);
      return Column(
        children: [
          Container(
            height: 170,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: bleuPrincipal, width: 2),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(14),
              child: GoogleMap(
                initialCameraPosition:
                    CameraPosition(target: position, zoom: 15),
                markers: {
                  Marker(
                    markerId: const MarkerId('position'),
                    position: position,
                    // Marqueur bleu
                    icon: BitmapDescriptor.defaultMarkerWithHue(
                        BitmapDescriptor.hueBlue),
                  ),
                },
                // Gestes désactivés : la carte ne doit pas bloquer le défilement de la page
                zoomControlsEnabled: false,
                scrollGesturesEnabled: false,
                zoomGesturesEnabled: false,
                rotateGesturesEnabled: false,
                tiltGesturesEnabled: false,
              ),
            ),
          ),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.location_on, size: 16, color: bleuPrincipal),
              const SizedBox(width: 4),
              Flexible(
                child: Text(
                  _adresse ?? '',
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                    color: bleuPrincipal,
                  ),
                ),
              ),
            ],
          ),
        ],
      );
    }

    // Pas encore de position : bouton bleu
    return SizedBox(
      width: double.infinity,
      child: FilledButton.icon(
        style: FilledButton.styleFrom(
          backgroundColor: bleuPrincipal,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        onPressed: _obtenirLocalisation,
        icon: const Icon(Icons.my_location),
        label: const Text('Obtenir ma localisation'),
      ),
    );
  }
}