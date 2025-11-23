import 'package:flutter/material.dart';
import '../controllers/filme_controller.dart';
import '../models/filme.dart';
import 'add_edit_screen.dart';
import 'detail_screen.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';

class ListScreen extends StatefulWidget {
  @override
  _ListScreenState createState() => _ListScreenState();
}

class _ListScreenState extends State<ListScreen> {
  final FilmeController controller = FilmeController();
  List<Filme> filmes = [];
  final TextEditingController _searchController = TextEditingController();
  final String nomeGrupo = '\nJhaylle Isabelly de Santana Silva\nPollyanna Karollynne Barbosa da Silva\nGeysianne Silva dos Santos';

  @override
  void initState() {
    super.initState();
    _load();
    _searchController.addListener(() {
      _onSearch(_searchController.text);
    });
  }

  Future<void> _load() async {
    final list = await controller.listar();
    setState(() {
      filmes = list;
    });
  }

  void _showGroupAlert() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text('Grupo'),
        content: Text(nomeGrupo),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('OK'),
          ),
        ],
      ),
    );
  }

  Future<void> _deleteFilme(int id) async {
    await controller.deletar(id);
    await _load();
  }

  void _openOptions(Filme f) {
    showModalBottomSheet(
      context: context,
      builder: (ctx) {
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: Icon(Icons.info),
                title: Text('Exibir Dados'),
                onTap: () {
                  Navigator.pop(ctx);
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => DetailScreen(filme: f)),
                  ).then((_) => _load());
                },
              ),
              ListTile(
                leading: Icon(Icons.edit),
                title: Text('Alterar'),
                onTap: () {
                  Navigator.pop(ctx);
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => AddEditScreen(filme: f)),
                  ).then((_) => _load());
                },
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildItem(Filme f) {
    return Dismissible(
      key: ValueKey(f.id ?? UniqueKey()),
      direction: DismissDirection.endToStart,
      background: Container(
        color: Colors.red,
        alignment: Alignment.centerRight,
        padding: EdgeInsets.symmetric(horizontal: 16),
        child: Icon(Icons.delete, color: Colors.white),
      ),
      onDismissed: (direction) async {
        if (f.id != null) await _deleteFilme(f.id!);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Filme deletado')),
        );
      },
      child: InkWell(
        onTap: () => _openOptions(f),
        child: Container(
          margin: EdgeInsets.symmetric(horizontal: 8, vertical: 6),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(8),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 4,
                offset: Offset(0, 2),
              ),
            ],
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(8),
                    bottomLeft: Radius.circular(0)),
                child: Image.network(
                  f.urlImagem,
                  width: 100,
                  height: 220,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) =>
                      Icon(Icons.broken_image, size: 50, color: Colors.grey),
                ),
              ),
              Expanded(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        f.titulo,
                        style: TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 16),
                      ),
                      SizedBox(height: 2),
                      Text(f.genero,
                          style:
                          TextStyle(color: Colors.grey[700], fontSize: 13)),
                      SizedBox(height: 2),
                      Text(f.duracao,
                          style:
                          TextStyle(color: Colors.grey[700], fontSize: 13)),
                      SizedBox(height: 6),
                      RatingBarIndicator(
                        rating: f.pontuacao,
                        itemBuilder: (context, index) =>
                            Icon(Icons.star, color: Colors.amber),
                        itemSize: 20,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _onSearch(String q) async {
    if (q.trim().isEmpty) {
      await _load();
      return;
    }
    final res = await controller.buscar(q);
    setState(() {
      filmes = res;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Filmes'),
        backgroundColor: Colors.blue,
        actions: [
          IconButton(
            icon: Icon(Icons.info_outline),
            onPressed: _showGroupAlert,
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: EdgeInsets.all(8.0),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Buscar por título ou gênero...',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
          ),
          Expanded(
            child: filmes.isEmpty
                ? Center(child: Text('Nenhum filme cadastrado'))
                : RefreshIndicator(
              onRefresh: _load,
              child: ListView.builder(
                itemCount: filmes.length,
                itemBuilder: (_, i) => _buildItem(filmes[i]),
              ),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.blue,
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => AddEditScreen()),
          ).then((_) => _load());
        },
        child: Icon(Icons.add),
      ),
    );
  }
}
