import 'package:flutter/material.dart';
import 'package:test_firebase/controllers/redacteur_controller.dart';
import 'package:test_firebase/models/redacteur.dart';

class SupprimerRedacteurPage extends StatelessWidget {
  const SupprimerRedacteurPage({
    super.key,
    required this.redacteur,
    required this.controller,
  });

  final Redacteur redacteur;
  final RedacteurController controller;

  Future<void> _supprimer(BuildContext context) async {
    try {
      await controller.supprimerRedacteur(redacteur.id);
      if (!context.mounted) {
        return;
      }
      await showDialog<void>(
        context: context,
        barrierDismissible: false,
        builder: (dialogContext) {
          return AlertDialog(
            title: const Text('Suppression réussie'),
            content: Text('${redacteur.nom} a été supprimé de Firestore.'),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(dialogContext),
                child: const Text('OK'),
              ),
            ],
          );
        },
      );
      if (context.mounted) {
        Navigator.pop(context);
      }
    } catch (e) {
      if (!context.mounted) {
        return;
      }
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(e.toString())));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Supprimer un rédacteur'),
        backgroundColor: const Color(0xFF6B1028),
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Icon(
              Icons.warning_amber_rounded,
              size: 72,
              color: Color(0xFF8B1E3F),
            ),
            const SizedBox(height: 16),
            Text(
              'Confirmer la suppression',
              style: Theme.of(context).textTheme.headlineSmall,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 12),
            Text(
              'Voulez-vous vraiment supprimer ${redacteur.nom} '
              '(${redacteur.specialite}) ? Cette action est définitive.',
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 28),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF8B1E3F),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 14,
                ),
              ),
              onPressed: () => _supprimer(context),
              child: const Text('Supprimer le rédacteur'),
            ),
            const SizedBox(height: 8),
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Annuler'),
            ),
          ],
        ),
      ),
    );
  }
}
