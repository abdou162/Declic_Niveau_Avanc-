import 'package:flutter/material.dart';

class SectionTexte extends StatelessWidget {
  const SectionTexte({super.key, required this.texte});

  final String texte;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      child: Text(
        texte,
        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
          height: 1.5,
          color: const Color(0xFF4A453F),
        ),
      ),
    );
  }
}
