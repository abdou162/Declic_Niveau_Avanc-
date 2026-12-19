import 'package:flutter/material.dart';
import '../modele/endroit.dart';
import '../theme/couleurs.dart';
import '../vue/endroit_detail.dart';

// Liste des endroits favoris (aucun état propre : la liste vient du provider)
class EndroitsList extends StatelessWidget {
  final List<Endroit> endroits;

  const EndroitsList({super.key, required this.endroits});

  @override
  Widget build(BuildContext context) {
    // Liste vide : message d'information
    if (endroits.isEmpty) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(24),
              decoration: const BoxDecoration(
                color: bleuClair,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.location_on_outlined,
                size: 56,
                color: bleuPrincipal,
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'Aucun endroit favori pour le moment.',
              style: TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
            ),
            const SizedBox(height: 4),
            const Text(
              'Appuyez sur + pour en ajouter un.',
              style: TextStyle(color: Colors.grey),
            ),
          ],
        ),
      );
    }

    // Liste non vide : une carte arrondie par endroit
    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
      itemCount: endroits.length,
      itemBuilder: (context, index) {
        final endroit = endroits[index];
        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          elevation: 1.5,
          color: Colors.white,
          clipBehavior: Clip.antiAlias,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          child: ListTile(
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            // Vignette cerclée de bleu
            leading: Container(
              padding: const EdgeInsets.all(2),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: bleuPrincipal, width: 2),
              ),
              child: CircleAvatar(
                radius: 26,
                backgroundImage: FileImage(endroit.image),
              ),
            ),
            title: Text(
              endroit.nom,
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
            subtitle: endroit.adresse != null
                ? Row(
                    children: [
                      const Icon(Icons.location_on,
                          size: 14, color: bleuPrincipal),
                      const SizedBox(width: 4),
                      Expanded(
                        child: Text(
                          endroit.adresse!,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  )
                : null,
            trailing: const Icon(Icons.chevron_right, color: bleuPrincipal),
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (context) => EndroitDetail(endroit: endroit),
                ),
              );
            },
          ),
        );
      },
    );
  }
}