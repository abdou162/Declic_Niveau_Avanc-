import 'package:flutter/material.dart';
import 'package:test_firebase/controllers/redacteur_controller.dart';

class AjoutRedacteurPage extends StatefulWidget {
  const AjoutRedacteurPage({super.key, required this.controller});

  final RedacteurController controller;

  @override
  State<AjoutRedacteurPage> createState() => _AjoutRedacteurPageState();
}

class _AjoutRedacteurPageState extends State<AjoutRedacteurPage> {
  final _formKey = GlobalKey<FormState>();
  final _nomController = TextEditingController();
  final _specialiteController = TextEditingController();
  bool _enCours = false;

  final ButtonStyle stylebouton = ElevatedButton.styleFrom(
    backgroundColor: const Color(0xFF6B1028),
    foregroundColor: Colors.white,
    padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 14),
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
  );

  @override
  void dispose() {
    _nomController.dispose();
    _specialiteController.dispose();
    super.dispose();
  }

  String? _validerChamp(String? valeur, String message) {
    if (valeur == null || valeur.trim().isEmpty) {
      return message;
    }
    return null;
  }

  Future<void> _ajouterRedacteur() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    setState(() => _enCours = true);
    try {
      await widget.controller.ajouterRedacteur(
        _nomController.text.trim(),
        _specialiteController.text.trim(),
      );
      if (!mounted) {
        return;
      }
      await _afficherSuccesDialog();
    } catch (e) {
      if (!mounted) {
        return;
      }
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(e.toString())));
    } finally {
      if (mounted) {
        setState(() => _enCours = false);
      }
    }
  }

  Future<void> _afficherSuccesDialog() async {
    await showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Rédacteur ajouté'),
          content: const Text('Le rédacteur a été enregistré dans Firestore.'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('OK'),
            ),
          ],
        );
      },
    );
    if (mounted) {
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ajouter un rédacteur'),
        backgroundColor: const Color(0xFF6B1028),
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                'Saisissez le nom et la spécialité du nouveau rédacteur.',
              ),
              const SizedBox(height: 20),
              TextFormField(
                controller: _nomController,
                textInputAction: TextInputAction.next,
                decoration: const InputDecoration(
                  labelText: 'Nom',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.person),
                ),
                validator: (valeur) =>
                    _validerChamp(valeur, 'Le nom est obligatoire.'),
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _specialiteController,
                textInputAction: TextInputAction.done,
                decoration: const InputDecoration(
                  labelText: 'Spécialité',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.category),
                ),
                validator: (valeur) =>
                    _validerChamp(valeur, 'La spécialité est obligatoire.'),
                onFieldSubmitted: (_) => _ajouterRedacteur(),
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                style: stylebouton,
                onPressed: _enCours ? null : _ajouterRedacteur,
                child: _enCours
                    ? const SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Text('Ajouter le rédacteur'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
