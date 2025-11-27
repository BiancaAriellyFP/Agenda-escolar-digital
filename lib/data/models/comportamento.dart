class Comportamento {
  String id;
  String alunoNome;
  String turma;
  DateTime data;
  String alimentacao;
  String repouso;
  String socializacao;
  List<String> eventos;
  String observacao;
  String? assinaturaProfessor;
  String? assinaturaResponsavel;

  Comportamento({
    required this.id,
    required this.alunoNome,
    required this.turma,
    required this.data,
    required this.alimentacao,
    required this.repouso,
    required this.socializacao,
    required this.eventos,
    required this.observacao,
    this.assinaturaProfessor,
    this.assinaturaResponsavel,
  });
}
