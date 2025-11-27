import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';
import '../../core/widgets/gradient_button.dart';
import '../../data/mock_db.dart';
import '../../data/models/recado.dart';

class AddRecadoPage extends StatefulWidget {
  const AddRecadoPage({super.key});
  @override
  State<AddRecadoPage> createState() => _AddRecadoPageState();
}

class _AddRecadoPageState extends State<AddRecadoPage> {
  final tituloCtrl = TextEditingController();
  final descCtrl = TextEditingController();
  String turma = '1º Ano A';
  final turmas = ['1º Ano A','1º Ano B','2º Ano A','Educação Infantil'];
  String error = '';

  void salvar() {
    if (tituloCtrl.text.trim().isEmpty || descCtrl.text.trim().isEmpty) { setState(()=> error='Preencha todos os campos'); return; }
    MockDB.recados.add(Recado(id: const Uuid().v4(), titulo: tituloCtrl.text.trim(), descricao: descCtrl.text.trim(), turma: turma, data: DateTime.now()));
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(title: const Text('Criar Recado')), body: Padding(padding: const EdgeInsets.all(16), child: Column(children: [
      TextField(controller: tituloCtrl, decoration: const InputDecoration(labelText: 'Título')),
      const SizedBox(height: 10),
      TextField(controller: descCtrl, decoration: const InputDecoration(labelText: 'Descrição'), maxLines: 5),
      const SizedBox(height: 10),
      DropdownButtonFormField(value: turma, decoration: const InputDecoration(border: InputBorder.none), items: turmas.map((t)=> DropdownMenuItem(value: t, child: Text(t))).toList(), onChanged: (v)=> setState(()=> turma = v!)),
      const SizedBox(height: 10),
      if (error.isNotEmpty) Text(error, style: const TextStyle(color: Colors.red)),
      const SizedBox(height: 12),
      GradientButton(label: 'Publicar', onPressed: salvar),
    ],)));
  }
}
