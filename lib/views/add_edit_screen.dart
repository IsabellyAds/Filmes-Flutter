import 'package:flutter/material.dart';
import '../models/filme.dart';
import '../controllers/filme_controller.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';

class AddEditScreen extends StatefulWidget {
  final Filme? filme;
  AddEditScreen({this.filme});

  @override
  _AddEditScreenState createState() => _AddEditScreenState();
}

class _AddEditScreenState extends State<AddEditScreen> {
  final _formKey = GlobalKey<FormState>();
  final FilmeController controller = FilmeController();

  final TextEditingController _urlController = TextEditingController();
  final TextEditingController _tituloController = TextEditingController();
  final TextEditingController _generoController = TextEditingController();
  final TextEditingController _duracaoController = TextEditingController();
  final TextEditingController _descricaoController = TextEditingController();
  final TextEditingController _anoController = TextEditingController();
  double _rating = 3.0;
  String _faixa = 'Livre';

  final List<String> faixas = ['Livre', '10', '12', '14', '16', '18'];

  @override
  void initState() {
    super.initState();
    if (widget.filme != null) {
      final f = widget.filme!;
      _urlController.text = f.urlImagem;
      _tituloController.text = f.titulo;
      _generoController.text = f.genero;
      _duracaoController.text = f.duracao;
      _descricaoController.text = f.descricao;
      _anoController.text = f.ano.toString();
      _rating = f.pontuacao;
      _faixa = f.faixaEtaria;
    }
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    final filme = Filme(
      id: widget.filme?.id,
      urlImagem: _urlController.text.trim(),
      titulo: _tituloController.text.trim(),
      genero: _generoController.text.trim(),
      faixaEtaria: _faixa,
      duracao: _duracaoController.text.trim(),
      pontuacao: _rating,
      descricao: _descricaoController.text.trim(),
      ano: int.parse(_anoController.text.trim()),
    );

    await controller.salvar(filme);
    Navigator.pop(context);
  }

  String? _notEmpty(String? v) {
    if (v == null || v.trim().isEmpty) return 'Campo obrigatório';
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final isEdit = widget.filme != null;
    return Scaffold(
      appBar: AppBar(title: Text(isEdit ? 'Alterar Filme' : 'Cadastrar Filme')),
      body: Padding(
        padding: EdgeInsets.all(12),
        child: SingleChildScrollView(
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                TextFormField(
                  controller: _urlController,
                  validator: _notEmpty,
                  decoration: InputDecoration(labelText: 'URL da imagem'),
                ),
                SizedBox(height: 8),
                TextFormField(
                  controller: _tituloController,
                  validator: _notEmpty,
                  decoration: InputDecoration(labelText: 'Título'),
                ),
                SizedBox(height: 8),
                TextFormField(
                  controller: _generoController,
                  validator: _notEmpty,
                  decoration: InputDecoration(labelText: 'Gênero'),
                ),
                SizedBox(height: 8),
                DropdownButtonFormField<String>(
                  value: _faixa,
                  items: faixas.map((f) => DropdownMenuItem(value: f, child: Text(f))).toList(),
                  onChanged: (v) => setState(() => _faixa = v ?? 'Livre'),
                  decoration: InputDecoration(labelText: 'Faixa Etária'),
                ),
                SizedBox(height: 8),
                TextFormField(
                  controller: _duracaoController,
                  validator: _notEmpty,
                  decoration: InputDecoration(labelText: 'Duração (ex: 2h 10m)'),
                ),
                SizedBox(height: 8),
                TextFormField(
                  controller: _anoController,
                  keyboardType: TextInputType.number,
                  validator: (v) {
                    if (_notEmpty(v) != null) return _notEmpty(v);
                    final parsed = int.tryParse(v!.trim());
                    if (parsed == null) return 'Ano inválido';
                    return null;
                  },
                  decoration: InputDecoration(labelText: 'Ano'),
                ),
                SizedBox(height: 12),
                Align(alignment: Alignment.centerLeft, child: Text('Pontuação (0 a 5)')),
                RatingBar.builder(
                  initialRating: _rating,
                  minRating: 0,
                  maxRating: 5,
                  allowHalfRating: true,
                  itemBuilder: (context, _) => Icon(Icons.star, color: Colors.amber),
                  onRatingUpdate: (r) => setState(() => _rating = r),
                ),
                SizedBox(height: 12),
                TextFormField(
                  controller: _descricaoController,
                  validator: _notEmpty,
                  maxLines: 4,
                  decoration: InputDecoration(labelText: 'Descrição'),
                ),
                SizedBox(height: 20),
                ElevatedButton(onPressed: _save, child: Text(isEdit ? 'Salvar Alterações' : 'Cadastrar')),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
