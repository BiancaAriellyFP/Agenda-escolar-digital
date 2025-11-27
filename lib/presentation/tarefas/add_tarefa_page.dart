import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';
import '../../core/widgets/gradient_button.dart';
import '../../data/mock_db.dart';
import '../../data/models/tarefa.dart';

class AddTarefaPage extends StatefulWidget { const AddTarefaPage({super.key}); @override State<AddTarefaPage> createState() => _AddTarefaPageState(); }

class _AddTarefaPageState extends State<AddTarefaPage> {
  final tituloCtrl = TextEditingController();
  final materiaCtrl = TextEditingController();
  DateTime? prazo;
  String turma = '1º Ano A';
  List<String> turmas = ['1º Ano A','1º Ano B','2º Ano A','Educação Infantil'];
  String error='';

  Future<void> pickDate() async {
    final d = await showDatePicker(context: context, initialDate: DateTime.now(), firstDate: DateTime.now(), lastDate: DateTime(2030));
    if (d!=null) setState(()=> prazo = d);
  }

  void salvar() {
    if (tituloCtrl.text.trim().isEmpty || materiaCtrl.text.trim().isEmpty || prazo==null) { setState(()=> error='Preencha título, matéria e prazo'); return; }
    MockDB.tarefas.add(Tarefa(id: const Uuid().v4(), titulo: tituloCtrl.text.trim(), materia: materiaCtrl.text.trim(), prazo: prazo!, turma: turma));
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(title: const Text('Criar Tarefa')), body: Padding(padding: const EdgeInsets.all(16), child: Column(children: [
      TextField(controller: tituloCtrl, decoration: const InputDecoration(labelText: 'Título')),
      const SizedBox(height: 8),
      TextField(controller: materiaCtrl, decoration: const InputDecoration(labelText: 'Matéria')),
      const SizedBox(height: 8),
      Row(children: [
        Expanded(child: OutlinedButton(onPressed: pickDate, child: Text(prazo==null? 'Selecionar prazo' : 'Prazo: ${prazo!.day}/${prazo!.month}/${prazo!.year}'))),
        const SizedBox(width: 8),
        Expanded(child: DropdownButtonFormField(value: turma, items: turmas.map((t)=> DropdownMenuItem(value: t, child: Text(t))).toList(), onChanged: (v)=> setState(()=> turma = v!))),
      ]),
      const SizedBox(height: 8),
      if (error.isNotEmpty) Text(error, style: const TextStyle(color: Colors.red)),
      const SizedBox(height: 12),
      GradientButton(label: 'Salvar Tarefa', onPressed: salvar),
    ],)));
  }
}
