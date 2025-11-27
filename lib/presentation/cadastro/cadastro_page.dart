import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';
import 'package:cpf_cnpj_validator/cpf_validator.dart';
import '../../core/widgets/gradient_button.dart';
import '../../data/mock_db.dart';
import '../../data/models/user.dart';

class CadastroPage extends StatefulWidget {
  const CadastroPage({super.key});
  @override
  State<CadastroPage> createState() => _CadastroPageState();
}

class _CadastroPageState extends State<CadastroPage> {
  final cpfMask = MaskTextInputFormatter(mask: '###.###.###-##', filter: {"#": RegExp(r'[0-9]')});
  final telMask = MaskTextInputFormatter(mask: '(##) #####-####', filter: {"#": RegExp(r'[0-9]')});
  final cpfCtrl = TextEditingController();
  final nomeCtrl = TextEditingController();
  final telCtrl = TextEditingController();

  File? foto;
  final picker = ImagePicker();
  String error = "";

  Future<bool> _requestCameraPermission() async {
    final status = await Permission.camera.status;
    if (status.isGranted) return true;
    final result = await Permission.camera.request();
    return result.isGranted;
  }

  Future<void> _takePhoto() async {
    if (!await _requestCameraPermission()) { ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Permissão negada'))); return; }
    final XFile? f = await picker.pickImage(source: ImageSource.camera, imageQuality: 70);
    if (f != null) setState(()=> foto = File(f.path));
  }

  Future<void> _chooseGallery() async {
    final XFile? f = await picker.pickImage(source: ImageSource.gallery, imageQuality: 70);
    if (f != null) setState(()=> foto = File(f.path));
  }

  void _register() {
    final rawCpf = cpfMask.getUnmaskedText();
    final rawTel = telMask.getUnmaskedText();
    if (nomeCtrl.text.trim().isEmpty || rawCpf.isEmpty || rawTel.isEmpty) { setState(()=> error='Preencha todos'); return; }
    if (!CPFValidator.isValid(rawCpf)) { setState(()=> error='CPF inválido'); return; }
    if (rawTel.length < 10) { setState(()=> error='Telefone inválido'); return; }

    MockDB.users.add(User(cpf: rawCpf, nome: nomeCtrl.text.trim(), telefone: telCtrl.text.trim(), fotoPath: foto?.path));
    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Cadastro criado. Senha padrão: 123456')));
    Navigator.pushReplacementNamed(context, '/home');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Criar Conta')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
        child: Column(children: [
          GestureDetector(
            onTap: _chooseGallery,
            child: CircleAvatar(radius: 54, backgroundImage: foto!=null? FileImage(foto!): null, backgroundColor: Colors.grey[300], child: foto==null? const Icon(Icons.camera_alt, size: 36): null),
          ),
          TextButton(onPressed: _takePhoto, child: const Text('Tirar foto')),
          const SizedBox(height: 16),
          Container(padding: const EdgeInsets.all(12), decoration: BoxDecoration(color: Colors.grey[100], borderRadius: BorderRadius.circular(14)), child: TextField(controller: nomeCtrl, decoration: const InputDecoration(border: InputBorder.none, labelText: 'Nome'))),
          const SizedBox(height: 12),
          Container(padding: const EdgeInsets.all(12), decoration: BoxDecoration(color: Colors.grey[100], borderRadius: BorderRadius.circular(14)), child: TextField(controller: cpfCtrl, inputFormatters: [cpfMask], keyboardType: TextInputType.number, decoration: const InputDecoration(border: InputBorder.none, labelText: 'CPF'))),
          const SizedBox(height: 12),
          Container(padding: const EdgeInsets.all(12), decoration: BoxDecoration(color: Colors.grey[100], borderRadius: BorderRadius.circular(14)), child: TextField(controller: telCtrl, inputFormatters: [telMask], keyboardType: TextInputType.phone, decoration: const InputDecoration(border: InputBorder.none, labelText: 'Telefone'))),
          const SizedBox(height: 12),
          if (error.isNotEmpty) Text(error, style: const TextStyle(color: Colors.red)),
          const SizedBox(height: 12),
          GradientButton(label: 'Cadastrar', onPressed: _register),
        ]),
      ),
    );
  }
}
