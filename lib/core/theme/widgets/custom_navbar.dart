import 'package:flutter/material.dart';
import '/core/theme/app_colors.dart';

class CustomNavbar extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;

  const CustomNavbar({super.key, required this.currentIndex, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 8),
      decoration: const BoxDecoration(
        boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 6)],
        color: Colors.white,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _item(Icons.home_rounded, "Início", 0),
          _item(Icons.calendar_today, "Calendário", 1),
          _item(Icons.mail_outline, "Recados", 2),
          _item(Icons.person_outline, "Perfil", 3),
        ],
      ),
    );
  }

  Widget _item(IconData icon, String label, int index) {
    final active = index == currentIndex;

    return GestureDetector(
      onTap: () => onTap(index),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: active ? AppColors.primary : Colors.grey),
          Text(label, style: TextStyle(fontSize: 12, color: active ? AppColors.primary : Colors.grey)),
        ],
      ),
    );
  }
}
