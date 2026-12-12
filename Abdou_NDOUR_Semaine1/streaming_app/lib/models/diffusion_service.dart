import 'dart:math';
import 'diffusion.dart';

// Service de génération aléatoire de diffusions
class DiffusionService {
  final Random _random;

  DiffusionService({Random? random}) : _random = random ?? Random();

  List<Diffusion> generer({int nombre = 5}) {
    final numeros = List.generate(nombre, (i) => i + 1)..shuffle(_random);
    return numeros.map((n) {
      final date = DateTime(
        2023,
        _random.nextInt(12) + 1,
        _random.nextInt(28) + 1,
      );
      return Diffusion(nom: 'Diffusion $n', date: date);
    }).toList();
  }
}