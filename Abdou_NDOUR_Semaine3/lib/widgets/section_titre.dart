import 'package:flutter/material.dart';

class SectionTitre extends StatelessWidget {
  const SectionTitre({
    super.key,
    required this.titre,
    required this.description,
  });

  final String titre;
  final String description;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            titre,
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.w700,
              color: const Color(0xFF6B1028),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            description,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
              color: const Color(0xFF3E3A36),
              height: 1.4,
            ),
          ),
        ],
      ),
    );
  }
}
