import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class CustomNavbar extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;
  const CustomNavbar({super.key, required this.currentIndex, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10),
      decoration: BoxDecoration(color: Theme.of(context).brightness==Brightness.light? Colors.white: Color(0xFF1C1C1E), boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 6)]),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _navItem(Icons.home_rounded, "Início", 0),
          _navItem(Icons.calendar_month, "Calendário", 1),
          _navItem(Icons.mail_outline, "Recados", 2),
          _navItem(Icons.person_outline, "Perfil", 3),
        ],
      ),
    );
  }

  Widget _navItem(IconData icon, String label, int index) {
    final active = currentIndex == index;
    return GestureDetector(
      onTap: () => onTap(index),
      child: Column(mainAxisSize: MainAxisSize.min, children: [
        Icon(icon, color: active ? AppColors.primary : Colors.grey),
        const SizedBox(height: 4),
        Text(label, style: TextStyle(fontSize: 12, color: active ? AppColors.primary : Colors.grey)),
      ]),
    );
  }
}
