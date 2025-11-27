import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:permission_handler/permission_handler.dart';
import '../../core/widgets/gradient_button.dart';
import '../../data/mock_db.dart';
import '../../data/models/user.dart';

class PerfilPage extends StatefulWidget { const PerfilPage({super.key}); @override State<PerfilPage> createState() => _PerfilPageState(); }

class _PerfilPageState extends State<PerfilPage> {
  User? user;
  final nomeCtrl = TextEditingController();
  final telCtrl = TextEditingController();
  final cpfCtrl = TextEditingController();
  File? foto;
  final picker = ImagePicker();

  @override
  void initState() {
    super.initState();
    if (MockDB.users.isNotEmpty) {
      user = MockDB.users.first;
      nomeCtrl.text = user!.nome;
      telCtrl.text = user!.telefone;
      cpfCtrl.text = user!.cpf;
      if (user!.fotoPath != null) foto = File(user!.fotoPath!);
    }
  }

  Future<bool> _requestCameraPermission() async {
    final status = await Permission.camera.status;
    if (status.isGranted) return true;
    final res = await Permission.camera.request();
    return res.isGranted;
  }

  Future<void> _takePhoto() async {
    if (!await _requestCameraPermission()) { ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Permissão negada'))); return; }
    final XFile? f = await picker.pickImage(source: ImageSource.camera);
    if (f != null) setState(()=> foto = File(f.path));
  }

  Future<void> _chooseGallery() async {
    final XFile? f = await picker.pickImage(source: ImageSource.gallery);
    if (f != null) setState(()=> foto = File(f.path));
  }

  void _save() {
    if (user==null) return;
    user!.nome = nomeCtrl.text;
    user!.telefone = telCtrl.text;
    user!.cpf = cpfCtrl.text;
    if (foto!=null) user!.fotoPath = foto!.path;
    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Perfil salvo')));
  }

  @override
  Widget build(BuildContext context) {
    if (user==null) return const Scaffold(body: Center(child: Text('Nenhum usuário cadastrado.')));
    return Scaffold(appBar: AppBar(title: const Text('Meu Perfil')), body: SingleChildScrollView(padding: const EdgeInsets.all(16), child: Column(children: [
      GestureDetector(onTap: _chooseGallery, child: CircleAvatar(radius:52, backgroundImage: foto!=null? FileImage(foto!): null, backgroundColor: Colors.grey[200], child: foto==null? const Icon(Icons.camera_alt, size:34): null)),
      TextButton(onPressed: _takePhoto, child: const Text('Tirar foto')),
      const SizedBox(height:12),
      TextField(controller: nomeCtrl, decoration: const InputDecoration(labelText: 'Nome')),
      const SizedBox(height:8),
      TextField(controller: telCtrl, decoration: const InputDecoration(labelText: 'Telefone')),
      const SizedBox(height:8),
      TextField(controller: cpfCtrl, decoration: const InputDecoration(labelText: 'CPF')),
      const SizedBox(height:12),
      GradientButton(label: 'Salvar alterações', onPressed: _save),
    ])));
  }
}
