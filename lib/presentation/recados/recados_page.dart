import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/widgets/custom_navbar.dart';
import '../../data/mock_db.dart';
import '../../data/models/recado.dart';

class RecadosPage extends StatefulWidget {
  const RecadosPage({super.key});
  @override
  State<RecadosPage> createState() => _RecadosPageState();
}

class _RecadosPageState extends State<RecadosPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: CustomNavbar(currentIndex: 2, onTap: (i) {
        if (i==0) Navigator.pushReplacementNamed(context, '/home');
        if (i==1) Navigator.pushReplacementNamed(context, '/calendario');
        if (i==3) Navigator.pushReplacementNamed(context, '/perfil');
      }),
      floatingActionButton: FloatingActionButton(backgroundColor: AppColors.primary, child: const Icon(Icons.add), onPressed: () => Navigator.pushNamed(context, '/recados/add').then((_) => setState((){}))),
      body: SafeArea(child: Column(children: [
        Container(padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 22), decoration: const BoxDecoration(gradient: LinearGradient(colors: [AppColors.gradientStart, AppColors.gradientEnd]), borderRadius: BorderRadius.vertical(bottom: Radius.circular(20))), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('Recados', style: Theme.of(context).textTheme.titleLarge?.copyWith(color: Colors.white)), const SizedBox(height: 6), const Text('Avisos enviados aos responsáveis', style: TextStyle(color: Colors.white70))])),
        const SizedBox(height: 12),
        Expanded(child: MockDB.recados.isEmpty ? const Center(child: Text('Nenhum recado')) : ListView.builder(padding: const EdgeInsets.all(12), itemCount: MockDB.recados.length, itemBuilder: (c,i){
          final r = MockDB.recados[i];
          return Card(child: ListTile(leading: CircleAvatar(backgroundColor: AppColors.primary.withOpacity(0.12), child: const Icon(Icons.mail_outline, color: AppColors.primary)), title: Text(r.titulo), subtitle: Text(r.descricao), trailing: Text('${r.data.day}/${r.data.month}')));
        }))
      ])),
    );
  }
}
