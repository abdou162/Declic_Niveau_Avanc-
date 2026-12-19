import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import '../modele/endroit.dart';
import '../theme/couleurs.dart';

// Page de détails d'un endroit : photo, nom, adresse, carte
class EndroitDetail extends StatelessWidget {
  final Endroit endroit;

  const EndroitDetail({super.key, required this.endroit});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          endroit.nom,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: Column(
        children: [
          // Photo pleine largeur, coins du bas arrondis
          ClipRRect(
            borderRadius: const BorderRadius.vertical(
              bottom: Radius.circular(24),
            ),
            child: Image.file(
              endroit.image,
              height: 250,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
          // Nom et adresse (l'adresse seulement si elle existe)
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  endroit.nom,
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                ),
                if (endroit.adresse != null) ...[
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      const Icon(Icons.location_on,
                          size: 18, color: bleuPrincipal),
                      const SizedBox(width: 4),
                      Expanded(
                        child: Text(
                          endroit.adresse!,
                          style: const TextStyle(color: bleuPrincipal),
                        ),
                      ),
                    ],
                  ),
                ],
              ],
            ),
          ),
          // Carte seulement si l'endroit a une localisation
          if (endroit.aLocalisation)
            Expanded(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: bleuPrincipal, width: 2),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(14),
                    child: GoogleMap(
                      initialCameraPosition: CameraPosition(
                        target: LatLng(endroit.latitude!, endroit.longitude!),
                        zoom: 15,
                      ),
                      markers: {
                        Marker(
                          markerId: MarkerId(endroit.id),
                          position:
                              LatLng(endroit.latitude!, endroit.longitude!),
                          icon: BitmapDescriptor.defaultMarkerWithHue(
                              BitmapDescriptor.hueBlue),
                        ),
                      },
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}