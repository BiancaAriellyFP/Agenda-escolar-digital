import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';
import '../../core/theme/app_colors.dart';
import '../../core/widgets/custom_navbar.dart';
import '../../data/mock_db.dart';
import '../../data/models/tarefa.dart';
import '../../data/models/recado.dart';

class CalendarioPage extends StatefulWidget {
  const CalendarioPage({super.key});
  @override
  State<CalendarioPage> createState() => _CalendarioPageState();
}

class _CalendarioPageState extends State<CalendarioPage> {
  DateTime focused = DateTime.now();
  DateTime? selected;

  List<dynamic> _itemsForDay(DateTime day) {
    final d = DateTime(day.year, day.month, day.day);
    final list = <dynamic>[];
    list.addAll(MockDB.tarefas.where((t) => DateTime(t.prazo.year, t.prazo.month, t.prazo.day)==d));
    list.addAll(MockDB.recados.where((r) => DateTime(r.data.year, r.data.month, r.data.day)==d));
    return list;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: CustomNavbar(currentIndex: 1, onTap: (i) {
        if (i == 0) Navigator.pushReplacementNamed(context, '/home');
        if (i == 2) Navigator.pushReplacementNamed(context, '/recados');
        if (i == 3) Navigator.pushReplacementNamed(context, '/perfil');
      }),
      body: SafeArea(child: Column(children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 22),
          decoration: const BoxDecoration(gradient: LinearGradient(colors: [AppColors.gradientStart, AppColors.gradientEnd]), borderRadius: BorderRadius.vertical(bottom: Radius.circular(20))),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('Calendário Escolar', style: Theme.of(context).textTheme.titleLarge?.copyWith(color: Colors.white)),
            const SizedBox(height: 6),
            const Text('Aulas • Eventos • Férias', style: TextStyle(color: Colors.white70)),
          ]),
        ),
        const SizedBox(height: 12),
        Expanded(child: Padding(padding: const EdgeInsets.symmetric(horizontal: 12), child:
        Column(children: [
          TableCalendar(firstDay: DateTime.utc(2010), lastDay: DateTime.utc(2030), focusedDay: focused, selectedDayPredicate: (d) => isSameDay(selected, d),
            onDaySelected: (selectedDay, focusedDay) {
              setState(() {
                selected = selectedDay;
                focused = focusedDay;
              });
            },
          ),
          const SizedBox(height: 10),
          Expanded(child: ListView(
            children: _itemsForDay(selected ?? focused).map((it) {
              if (it is Tarefa) return ListTile(title: Text(it.titulo), subtitle: Text('Prazo: ${it.prazo.day}/${it.prazo.month}'));
              if (it is Recado) return ListTile(title: Text(it.titulo), subtitle: Text(it.descricao));
              return const SizedBox.shrink();
            }).toList(),
          )),
        ],)
        ))
      ])),
    );
  }
}
