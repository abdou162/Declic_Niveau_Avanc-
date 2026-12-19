import 'dart:io';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';
import '../modele/endroit.dart';

// Accès à la base SQLite locale (aucun widget ici)
class BaseEndroits {
  static Database? _base;

  // Ouvre la base une seule fois, la crée au premier lancement
  static Future<Database> _ouvrir() async {
    if (_base != null) return _base!;
    final dossier = await getDatabasesPath();
    _base = await openDatabase(
      p.join(dossier, 'endroits.db'),
      version: 1,
      onCreate: (db, version) {
        return db.execute('''
          CREATE TABLE endroits(
            id TEXT PRIMARY KEY,
            nom TEXT NOT NULL,
            image_chemin TEXT NOT NULL,
            latitude REAL,
            longitude REAL,
            adresse TEXT,
            ajoute_le INTEGER NOT NULL
          )
        ''');
      },
    );
    return _base!;
  }

  // Ajoute un endroit (la date d'ajout sert à garder le plus récent en tête)
  static Future<void> inserer(Endroit endroit) async {
    final db = await _ouvrir();
    await db.insert('endroits', {
      ...endroit.toMap(),
      'ajoute_le': DateTime.now().millisecondsSinceEpoch,
    });
  }

  // Supprime un endroit par son id
  static Future<void> supprimer(String id) async {
    final db = await _ouvrir();
    await db.delete('endroits', where: 'id = ?', whereArgs: [id]);
  }

  // Lit tous les endroits, du plus récent au plus ancien
  static Future<List<Endroit>> toutLire() async {
    final db = await _ouvrir();
    final lignes = await db.query('endroits', orderBy: 'ajoute_le DESC');
    return lignes.map(Endroit.fromMap).toList();
  }

  // La photo de image_picker est dans un dossier temporaire (cache) :
  // on la copie dans le dossier de documents de l'application pour la conserver
  static Future<File> copierImage(File source) async {
    final dossier = await getApplicationDocumentsDirectory();
    final nom =
        '${DateTime.now().millisecondsSinceEpoch}${p.extension(source.path)}';
    return source.copy(p.join(dossier.path, nom));
  }
}