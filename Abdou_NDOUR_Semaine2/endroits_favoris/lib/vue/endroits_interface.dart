import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/endroits_provider.dart';
import '../theme/couleurs.dart';
import '../widgets/endroits_list.dart';
import 'ajout_endroit.dart';

// Écran principal : ConsumerWidget (pas d'état local)
class EndroitsInterface extends ConsumerWidget {
  const EndroitsInterface({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // watch : l'écran est reconstruit à chaque changement de la liste
    final endroits = ref.watch(endroitsProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Mes endroits préférés',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          // Bouton + rond et blanc sur la barre bleue
          Padding(
            padding: const EdgeInsets.only(right: 8),
            child: IconButton.filled(
              tooltip: 'Ajouter un endroit',
              style: IconButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: bleuPrincipal,
              ),
              icon: const Icon(Icons.add),
              onPressed: () {
                Navigator.of(context).push(
                  MaterialPageRoute(builder: (context) => const AjoutEndroit()),
                );
              },
            ),
          ),
        ],
      ),
      body: EndroitsList(endroits: endroits),
    );
  }
}