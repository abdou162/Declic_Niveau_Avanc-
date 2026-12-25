import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:test_firebase/widgets/section_texte.dart';
import 'package:test_firebase/widgets/section_titre.dart';

void main() {
  testWidgets('Les sections d\'accueil affichent le magazine', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: Column(
            children: [
              SectionTitre(
                titre: 'Magazine Infos',
                description: 'La rédaction',
              ),
              SectionTexte(texte: 'Un texte descriptif.'),
            ],
          ),
        ),
      ),
    );

    expect(find.text('Magazine Infos'), findsOneWidget);
    expect(find.text('La rédaction'), findsOneWidget);
    expect(find.text('Un texte descriptif.'), findsOneWidget);
  });
}
