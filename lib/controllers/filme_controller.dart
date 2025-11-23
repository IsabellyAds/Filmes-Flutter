import '../models/filme.dart';
import '../database/database_helper.dart';

class FilmeController {
  final db = DatabaseHelper.instance;

  Future<List<Filme>> listar() async {
    return await db.getAllFilmes();
  }

  Future<int> salvar(Filme f) async {
    if (f.id == null) {
      return await db.insertFilme(f);
    } else {
      return await db.updateFilme(f);
    }
  }

  Future<int> deletar(int id) async {
    return await db.deleteFilme(id);
  }

  Future<List<Filme>> buscar(String q) async {
    return await db.searchFilmes(q);
  }
}
