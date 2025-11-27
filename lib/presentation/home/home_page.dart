import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/widgets/custom_navbar.dart';
import 'widgets/home_header.dart';
import 'widgets/quick_action_card.dart';
import 'widgets/stat_card.dart';

class HomePage extends StatefulWidget {
  final VoidCallback onToggleTheme;
  const HomePage({super.key, required this.onToggleTheme});
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int currentIndex = 0;
  @override
  Widget build(BuildContext context) {
    final pages = [
      _homeContent(),
      const Center(child: Text('Calendário (abrir rota)')),
      const Center(child: Text('Recados (abrir rota)')),
      const Center(child: Text('Perfil (abrir rota)')),
    ];
    return Scaffold(
      body: SafeArea(child: pages[currentIndex]),
      bottomNavigationBar: CustomNavbar(currentIndex: currentIndex, onTap: (i) {
        if (i==0) setState(()=> currentIndex = 0);
        if (i==1) Navigator.pushReplacementNamed(context, '/calendario');
        if (i==2) Navigator.pushReplacementNamed(context, '/recados');
        if (i==3) Navigator.pushReplacementNamed(context, '/perfil');
      }),
    );
  }

  Widget _homeContent(){
    return SingleChildScrollView(
      child: Column(children: [
        const HomeHeader(),
        const SizedBox(height: 16),
        Padding(padding: const EdgeInsets.symmetric(horizontal: 20), child:
        Row(children: const [
          Expanded(child: StatCard(label: 'Avisos', value: '0', color: AppColors.cardBlue)),
          SizedBox(width: 12),
          Expanded(child: StatCard(label: 'Tarefas', value: '0', color: AppColors.cardPurple)),
        ])
        ),
        const SizedBox(height: 12),
        Padding(padding: const EdgeInsets.symmetric(horizontal: 20), child:
        Row(children: const [
          Expanded(child: StatCard(label: 'Comport.', value: '0', color: AppColors.cardGreen)),
          SizedBox(width: 12),
          Expanded(child: StatCard(label: 'Eventos', value: '0', color: AppColors.cardOrange)),
        ])
        ),
        const SizedBox(height: 20),
        Padding(padding: const EdgeInsets.symmetric(horizontal: 20), child:
        Column(children: const [
          QuickActionCard(icon: Icons.mail_outline, title: 'Criar Recado', subtitle: 'Enviar aviso', route: '/recados/add'),
          SizedBox(height: 12),
          QuickActionCard(icon: Icons.assignment_add, title: 'Criar Tarefa', subtitle: 'Adicionar dever', route: '/tarefas/add'),
          SizedBox(height: 12),
          QuickActionCard(icon: Icons.mood, title: 'Comportamento', subtitle: 'Registrar comportamento', route: '/comportamento/registro'),
        ])
        ),
        const SizedBox(height: 40),
      ]),
    );
  }
}
