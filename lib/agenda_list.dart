import 'package:flutter/material.dart';
import 'agenda_service.dart';
import 'agenda.dart';
import 'agenda_form.dart';

class AgendaList extends StatefulWidget {
  const AgendaList({super.key});

  @override
  State<AgendaList> createState() => _AgendaListState();
}

class _AgendaListState extends State<AgendaList> {
  final AgendaService _service = AgendaService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Daftar Agenda'),
      ),
      body: FutureBuilder<List<Agenda>>(
        future: _service.getAll(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(
              child: Text("Belum ada agenda."),
            );
          }

          final agendas = snapshot.data!;

          return ListView.builder(
            itemCount: agendas.length,
            itemBuilder: (context, index) {
              final agenda = agendas[index];
              return ListTile(
                title: Text(agenda.judul),
                subtitle: Text(agenda.keterangan),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.edit),
                      onPressed: () async {
                        await Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => AgendaForm(agenda: agenda),
                          ),
                        );
                        setState(() {});
                      },
                    ),
                    IconButton(
                      icon: const Icon(Icons.delete, color: Colors.red),
                      onPressed: () async {
                        await _service.delete(agenda.id!);
                        setState(() {});
                      },
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const AgendaForm(),
            ),
          );
          setState(() {});
        },
      ),
    );
  }
}
