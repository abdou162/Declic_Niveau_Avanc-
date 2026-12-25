import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:test_firebase/controllers/redacteur_controller.dart';
import 'package:test_firebase/models/redacteur.dart';
import 'package:test_firebase/views/modifier_redacteur_page.dart';
import 'package:test_firebase/views/supprimer_redacteur_page.dart';

class RedacteurInfoPage extends StatelessWidget {
  const RedacteurInfoPage({super.key, required this.controller});

  final RedacteurController controller;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Informations des rédacteurs'),
        backgroundColor: const Color(0xFF6B1028),
        foregroundColor: Colors.white,
      ),
      body: StreamBuilder<QuerySnapshot>(
        stream: controller.redacteursStream,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Text(
                  'Erreur de lecture Firestore : ${snapshot.error}',
                  textAlign: TextAlign.center,
                ),
              ),
            );
          }
          if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
            return const Center(child: Text('Aucun rédacteur trouvé.'));
          }

          final redacteurs =
              snapshot.data!.docs
                  .map((doc) => Redacteur.fromFirestore(doc))
                  .toList()
                ..sort(
                  (a, b) => a.nom.toLowerCase().compareTo(b.nom.toLowerCase()),
                );

          return ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: redacteurs.length,
            itemBuilder: (context, index) {
              final redacteur = redacteurs[index];
              return Card(
                child: ListTile(
                  leading: const CircleAvatar(
                    backgroundColor: Color(0xFF6B1028),
                    child: Icon(Icons.person, color: Colors.white),
                  ),
                  title: Text(redacteur.nom),
                  subtitle: Text(redacteur.specialite),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        tooltip: 'Modifier',
                        icon: const Icon(Icons.edit),
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute<void>(
                              builder: (_) => ModifierRedacteurPage(
                                redacteur: redacteur,
                                controller: controller,
                              ),
                            ),
                          );
                        },
                      ),
                      IconButton(
                        tooltip: 'Supprimer',
                        icon: const Icon(
                          Icons.delete,
                          color: Color(0xFF8B1E3F),
                        ),
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute<void>(
                              builder: (_) => SupprimerRedacteurPage(
                                redacteur: redacteur,
                                controller: controller,
                              ),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
