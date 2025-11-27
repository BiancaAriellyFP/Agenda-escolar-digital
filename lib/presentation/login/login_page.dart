import 'package:flutter/material.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';
import '../../core/theme/app_colors.dart';
import '../../core/widgets/gradient_button.dart';
import '../../data/mock_db.dart';
import 'package:cpf_cnpj_validator/cpf_validator.dart';

class LoginPage extends StatefulWidget {
  final VoidCallback onToggleTheme;
  const LoginPage({super.key, required this.onToggleTheme});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final cpfFormatter = MaskTextInputFormatter(mask: '###.###.###-##', filter: {"#": RegExp(r'[0-9]')});
  final cpfCtrl = TextEditingController();
  final senhaCtrl = TextEditingController();
  String error = "";

  void doLogin() {
    final rawCpf = cpfFormatter.getUnmaskedText();
    final senha = senhaCtrl.text.trim();
    if (rawCpf.isEmpty || senha.isEmpty) { setState(()=> error="Preencha os campos"); return; }
    if (!CPFValidator.isValid(rawCpf)) { setState(()=> error="CPF inválido"); return; }
    final found = MockDB.users.any((u) => u.cpf == rawCpf);
    if (!found || senha != "123456") { setState(()=> error="CPF ou senha inválidos"); return; }
    Navigator.pushReplacementNamed(context, '/home');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 30),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            const SizedBox(height: 10),
            Text("SINALED", style: Theme.of(context).textTheme.titleLarge?.copyWith(color: AppColors.primary)),
            const SizedBox(height: 6),
            const Text("Acesso do Educador", style: TextStyle(color: Colors.grey)),
            const SizedBox(height: 30),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(color: Colors.grey[100], borderRadius: BorderRadius.circular(14)),
              child: TextField(controller: cpfCtrl, inputFormatters: [cpfFormatter], keyboardType: TextInputType.number, decoration: const InputDecoration(border: InputBorder.none, labelText: "CPF", prefixIcon: Icon(Icons.badge_outlined))),
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(color: Colors.grey[100], borderRadius: BorderRadius.circular(14)),
              child: TextField(controller: senhaCtrl, obscureText: true, decoration: const InputDecoration(border: InputBorder.none, labelText: "Senha", prefixIcon: Icon(Icons.lock_outline))),
            ),
            const SizedBox(height: 12),
            if (error.isNotEmpty) Text(error, style: const TextStyle(color: Colors.red)),
            const SizedBox(height: 16),
            GradientButton(label: "Entrar", onPressed: doLogin),
            const SizedBox(height: 12),
            Center(child: TextButton(onPressed: () => Navigator.pushNamed(context, '/cadastro'), child: const Text("Criar cadastro"))),
            const Spacer(),
            Center(child: IconButton(onPressed: widget.onToggleTheme, icon: const Icon(Icons.dark_mode))),
          ]),
        ),
      ),
    );
  }
}
