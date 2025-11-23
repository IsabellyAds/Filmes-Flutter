import 'dart:async';
import 'dart:io';
import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';
import '../models/filme.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._privateConstructor();
  static Database? _database;

  DatabaseHelper._privateConstructor();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    Directory documentsDirectory = await getApplicationDocumentsDirectory();
    final path = join(documentsDirectory.path, 'filmes.db');
    return await openDatabase(
      path,
      version: 1,
      onCreate: _onCreate,
    );
  }

  FutureOr<void> _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE filmes (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        urlImagem TEXT NOT NULL,
        titulo TEXT NOT NULL,
        genero TEXT NOT NULL,
        faixaEtaria TEXT NOT NULL,
        duracao TEXT NOT NULL,
        pontuacao REAL NOT NULL,
        descricao TEXT NOT NULL,
        ano INTEGER NOT NULL
      )
    ''');
  }

  Future<int> insertFilme(Filme filme) async {
    final db = await database;
    return await db.insert('filmes', filme.toMap());
  }

  Future<List<Filme>> getAllFilmes() async {
    final db = await database;
    final maps = await db.query('filmes', orderBy: 'titulo COLLATE NOCASE');
    return maps.map((m) => Filme.fromMap(m)).toList();
  }

  Future<int> updateFilme(Filme filme) async {
    final db = await database;
    return await db.update('filmes', filme.toMap(), where: 'id = ?', whereArgs: [filme.id]);
  }

  Future<int> deleteFilme(int id) async {
    final db = await database;
    return await db.delete('filmes', where: 'id = ?', whereArgs: [id]);
  }

  Future<List<Filme>> searchFilmes(String query) async {
    final db = await database;
    final maps = await db.query('filmes',
        where: 'titulo LIKE ? OR genero LIKE ?',
        whereArgs: ['%$query%', '%$query%']);
    return maps.map((m) => Filme.fromMap(m)).toList();
  }
}
