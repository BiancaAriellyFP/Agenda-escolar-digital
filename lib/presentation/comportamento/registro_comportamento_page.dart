import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';

import '../../core/widgets/gradient_button.dart';
import '../../data/mock_db.dart';
import '../../data/models/comportamento.dart';

class RegistroComportamentoPage extends StatefulWidget {
  const RegistroComportamentoPage({super.key});

  @override
  State<RegistroComportamentoPage> createState() =>
      _RegistroComportamentoPageState();
}

class _RegistroComportamentoPageState extends State<RegistroComportamentoPage> {
  String turma = 'Educação Infantil';
  List<String> turmas = ['Educação Infantil', '1º Ano A', '1º Ano B'];

  String aluno = 'Lucas Andrade';
  List<String> alunos = ['Lucas Andrade', 'Maria', 'Pedro'];

  String alimentacao = '';
  String repouso = '';
  String socializacao = '';

  List<String> eventosSelecionados = [];

  final obsCtrl = TextEditingController();
  final assinaturaProf = TextEditingController();
  final assinaturaResp = TextEditingController();

  String error = '';

  void salvar() {
    if (alimentacao.isEmpty ||
        repouso.isEmpty ||
        socializacao.isEmpty ||
        assinaturaProf.text.isEmpty) {
      setState(() => error = 'Preencha os campos obrigatórios');
      return;
    }

    MockDB.comportamentos.add(
      Comportamento(
        id: const Uuid().v4(),
        alunoNome: aluno,
        turma: turma,
        data: DateTime.now(),
        alimentacao: alimentacao,
        repouso: repouso,
        socializacao: socializacao,
        eventos: eventosSelecionados,
        observacao: obsCtrl.text.trim(),
        assinaturaProfessor: assinaturaProf.text.trim(),
        assinaturaResponsavel: assinaturaResp.text.trim(),
      ),
    );

    Navigator.pop(context);
  }

  /// CHIP CORRIGIDO
  Widget _chip(String label, bool active, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        decoration: BoxDecoration(
          color: active ? Colors.blue : Colors.grey[200],
          borderRadius: BorderRadius.circular(12),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: active ? Colors.white : Colors.black87,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Registrar Comportamento')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ---------- TURMA ----------
            const Text('Turma', style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            DropdownButtonFormField(
              value: turma,
              items: turmas
                  .map((t) => DropdownMenuItem(value: t, child: Text(t)))
                  .toList(),
              onChanged: (v) => setState(() => turma = v!),
            ),

            const SizedBox(height: 12),

            // ---------- ALUNO ----------
            const Text('Aluno', style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            DropdownButtonFormField(
              value: aluno,
              items: alunos
                  .map((a) => DropdownMenuItem(value: a, child: Text(a)))
                  .toList(),
              onChanged: (v) => setState(() => aluno = v!),
            ),

            const SizedBox(height: 14),

            // ---------- ALIMENTAÇÃO ----------
            const Text('Alimentação',
                style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              children: ['Comeu bem', 'Comeu pouco', 'Não comeu']
                  .map((o) => _chip(
                o,
                alimentacao == o,
                    () => setState(() => alimentacao = o),
              ))
                  .toList(),
            ),

            const SizedBox(height: 12),

            // ---------- REPOUSO ----------
            const Text('Repouso', style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              children: ['Dormiu', 'Não dormiu']
                  .map((o) => _chip(
                o,
                repouso == o,
                    () => setState(() => repouso = o),
              ))
                  .toList(),
            ),

            const SizedBox(height: 12),

            // ---------- SOCIALIZAÇÃO ----------
            const Text('Socialização',
                style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              children: ['Socializou bem', 'Agitado', 'Calmo']
                  .map((o) => _chip(
                o,
                socializacao == o,
                    () => setState(() => socializacao = o),
              ))
                  .toList(),
            ),

            const SizedBox(height: 12),

            // ---------- EVENTOS ----------
            const Text('Eventos do dia',
                style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              children: [
                'Caiu',
                'Machucou',
                'Agressividade',
                'Compartilhou',
                'Chorou muito',
                'Participativo'
              ]
                  .map(
                    (e) => _chip(
                  e,
                  eventosSelecionados.contains(e),
                      () {
                    setState(() {
                      eventosSelecionados.contains(e)
                          ? eventosSelecionados.remove(e)
                          : eventosSelecionados.add(e);
                    });
                  },
                ),
              )
                  .toList(),
            ),

            const SizedBox(height: 12),

            // ---------- OBSERVAÇÕES ----------
            TextField(
              controller: obsCtrl,
              maxLines: 4,
              decoration: const InputDecoration(labelText: 'Observações'),
            ),

            const SizedBox(height: 12),

            // ---------- ASSINATURA PROF ----------
            TextField(
              controller: assinaturaProf,
              decoration:
              const InputDecoration(labelText: 'Assinatura do professor'),
            ),

            const SizedBox(height: 12),

            // ---------- ASS RESPONSÁVEL ----------
            TextField(
              controller: assinaturaResp,
              decoration: const InputDecoration(
                  labelText: 'Assinatura do responsável (opcional)'),
            ),

            const SizedBox(height: 12),

            if (error.isNotEmpty)
              Text(
                error,
                style: const TextStyle(color: Colors.red),
              ),

            const SizedBox(height: 12),

            GradientButton(label: 'Salvar Registro', onPressed: salvar),
          ],
        ),
      ),
    );
  }
}
