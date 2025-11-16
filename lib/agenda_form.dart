import 'package:flutter/material.dart';
import 'agenda.dart';
import 'agenda_service.dart';

class AgendaForm extends StatefulWidget {
  final Agenda? agenda;

  const AgendaForm({super.key, this.agenda});

  @override
  State<AgendaForm> createState() => _AgendaFormState();
}

class _AgendaFormState extends State<AgendaForm> {
  final TextEditingController _judulCtrl = TextEditingController();
  final TextEditingController _ketCtrl = TextEditingController();
  final AgendaService _service = AgendaService();

  @override
  void initState() {
    super.initState();

    if (widget.agenda != null) {
      _judulCtrl.text = widget.agenda!.judul;
      _ketCtrl.text = widget.agenda!.keterangan;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.agenda == null ? "Tambah Agenda" : "Edit Agenda"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: _judulCtrl,
              decoration: const InputDecoration(
                labelText: "Judul",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 15),
            TextField(
              controller: _ketCtrl,
              maxLines: 3,
              decoration: const InputDecoration(
                labelText: "Keterangan",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () async {
                final agenda = Agenda(
                  judul: _judulCtrl.text,
                  keterangan: _ketCtrl.text,
                );

                if (widget.agenda == null) {
                  await _service.create(agenda);
                } else {
                  await _service.update(widget.agenda!.id!, agenda);
                }

                Navigator.pop(context);
              },
              child: const Text("Simpan"),
            )
          ],
        ),
      ),
    );
  }
}
