class Filme {
  int? id;
  String urlImagem;
  String titulo;
  String genero;
  String faixaEtaria;
  String duracao;
  double pontuacao;
  String descricao;
  int ano;

  Filme({
    this.id,
    required this.urlImagem,
    required this.titulo,
    required this.genero,
    required this.faixaEtaria,
    required this.duracao,
    required this.pontuacao,
    required this.descricao,
    required this.ano,
  });

  Map<String, dynamic> toMap() {
    final map = <String, dynamic>{
      'urlImagem': urlImagem,
      'titulo': titulo,
      'genero': genero,
      'faixaEtaria': faixaEtaria,
      'duracao': duracao,
      'pontuacao': pontuacao,
      'descricao': descricao,
      'ano': ano,
    };
    if (id != null) map['id'] = id;
    return map;
  }

  factory Filme.fromMap(Map<String, dynamic> map) {
    return Filme(
      id: map['id'] as int?,
      urlImagem: map['urlImagem'] as String,
      titulo: map['titulo'] as String,
      genero: map['genero'] as String,
      faixaEtaria: map['faixaEtaria'] as String,
      duracao: map['duracao'] as String,
      pontuacao: (map['pontuacao'] as num).toDouble(),
      descricao: map['descricao'] as String,
      ano: map['ano'] as int,
    );
  }
}
