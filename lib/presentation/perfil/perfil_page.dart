import 'package:flutter/material.dart';

class PerfilPage extends StatelessWidget {
  const PerfilPage({super.key, this.onToggleTheme});

  final VoidCallback? onToggleTheme;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Meu Perfil"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const CircleAvatar(
              radius: 45,
              backgroundImage: AssetImage('assets/images/user.png'),
            ),
            const SizedBox(height: 20),

            const Text(
              "Nome do Educador",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 30),
            const Divider(),

            // 🔥 SWITCH PARA TEMA ESCURO / CLARO
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  "Tema Escuro",
                  style: TextStyle(fontSize: 18),
                ),
                Switch(
                  value: isDark,
                  onChanged: (_) => onToggleTheme?.call(),
                ),
              ],
            ),

            const Divider(),
            const SizedBox(height: 20),

            const Text("Configurações adicionais...",
                style: TextStyle(fontSize: 16, color: Colors.grey)),
          ],
        ),
      ),
    );
  }
}
