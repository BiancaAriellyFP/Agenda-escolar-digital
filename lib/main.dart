import 'package:flutter/material.dart';
import 'core/theme/app_theme.dart';
import 'presentation/login/login_page.dart';
import 'presentation/cadastro/cadastro_page.dart';
import 'presentation/home/home_page.dart';
import 'presentation/calendario/calendario_page.dart';
import 'presentation/recados/recados_page.dart';
import 'presentation/recados/add_recado_page.dart';
import 'presentation/tarefas/add_tarefa_page.dart';
import 'presentation/comportamento/registro_comportamento_page.dart';
import 'presentation/perfil/perfil_page.dart';

void main() {
  runApp(const SinaledApp());
}

class SinaledApp extends StatefulWidget {
  const SinaledApp({super.key});
  @override
  State<SinaledApp> createState() => _SinaledAppState();
}

class _SinaledAppState extends State<SinaledApp> {
  bool dark = false;

  void toggleTheme() => setState(() => dark = !dark);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SINALED Educador',
      debugShowCheckedModeBanner: false,

      // TEMAS
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: dark ? ThemeMode.dark : ThemeMode.light,

      initialRoute: '/login',
      routes: {
        '/login': (_) => LoginPage(onToggleTheme: toggleTheme),
        '/cadastro': (_) => const CadastroPage(),
        '/home': (_) => HomePage(onToggleTheme: toggleTheme),
        '/calendario': (_) => const CalendarioPage(),
        '/recados': (_) => const RecadosPage(),
        '/recados/add': (_) => const AddRecadoPage(),
        '/tarefas/add': (_) => const AddTarefaPage(),
        '/comportamento/registro': (_) => const RegistroComportamentoPage(),
        '/perfil': (_) => PerfilPage(onToggleTheme: toggleTheme),
      },
    );
  }
}
