import 'package:flutter/material.dart';
import 'feedback_list_page.dart';
import 'model/feedback_item.dart';

class FeedbackFormPage extends StatefulWidget {
  const FeedbackFormPage({super.key});

  @override
  State<FeedbackFormPage> createState() => _FeedbackFormPageState();
}

class _FeedbackFormPageState extends State<FeedbackFormPage> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _nama = TextEditingController();
  final TextEditingController _nim = TextEditingController();
  String _fakultas = 'Teknik';
  List<String> _fasilitas = [];
  double _nilai = 3;
  String _jenisFeedback = 'Apresiasi';
  bool _setuju = false;
  final TextEditingController _pesan = TextEditingController();

  void _submit() {
    if (!_setuju) {
      showDialog(
        context: context,
        builder: (_) => AlertDialog(
          title: const Text('Konfirmasi'),
          content: const Text('Harap aktifkan persetujuan sebelum menyimpan.'),
          actions: [
            TextButton(onPressed: () => Navigator.pop(context), child: const Text('OK'))
          ],
        ),
      );
      return;
    }

    if (_formKey.currentState!.validate()) {
      final feedback = FeedbackItem(
        nama: _nama.text,
        nim: _nim.text,
        fakultas: _fakultas,
        fasilitas: _fasilitas,
        nilaiKepuasan: _nilai,
        jenisFeedback: _jenisFeedback,
        pesan: _pesan.text,
        setuju: _setuju,
      );

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Feedback berhasil disimpan!')),
      );

      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => FeedbackListPage(data: [feedback])),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Form Feedback Mahasiswa')),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            TextFormField(
              controller: _nama,
              decoration: const InputDecoration(labelText: 'Nama Mahasiswa'),
              validator: (v) => v!.isEmpty ? 'Harus diisi' : null,
            ),
            TextFormField(
              controller: _nim,
              decoration: const InputDecoration(labelText: 'NIM'),
              keyboardType: TextInputType.number,
              validator: (v) => v!.isEmpty ? 'Harus diisi' : null,
            ),
            DropdownButtonFormField(
              value: _fakultas,
              items: ['Teknik', 'Ekonomi', 'Hukum', 'Kedokteran']
                  .map((f) => DropdownMenuItem(value: f, child: Text(f)))
                  .toList(),
              onChanged: (v) => setState(() => _fakultas = v!),
              decoration: const InputDecoration(labelText: 'Fakultas'),
            ),
            const SizedBox(height: 10),
            const Text('Fasilitas yang dinilai:'),
            CheckboxListTile(
              title: const Text('Ruang Kelas'),
              value: _fasilitas.contains('Ruang Kelas'),
              onChanged: (v) {
                setState(() {
                  v! ? _fasilitas.add('Ruang Kelas') : _fasilitas.remove('Ruang Kelas');
                });
              },
            ),
            CheckboxListTile(
              title: const Text('Perpustakaan'),
              value: _fasilitas.contains('Perpustakaan'),
              onChanged: (v) {
                setState(() {
                  v! ? _fasilitas.add('Perpustakaan') : _fasilitas.remove('Perpustakaan');
                });
              },
            ),
            const SizedBox(height: 10),
            const Text('Nilai Kepuasan (1–5):'),
            Slider(
              value: _nilai,
              min: 1,
              max: 5,
              divisions: 4,
              label: _nilai.round().toString(),
              onChanged: (v) => setState(() => _nilai = v),
            ),
            const Text('Jenis Feedback:'),
            RadioListTile(
              title: const Text('Apresiasi'),
              value: 'Apresiasi',
              groupValue: _jenisFeedback,
              onChanged: (v) => setState(() => _jenisFeedback = v!),
            ),
            RadioListTile(
              title: const Text('Saran'),
              value: 'Saran',
              groupValue: _jenisFeedback,
              onChanged: (v) => setState(() => _jenisFeedback = v!),
            ),
            RadioListTile(
              title: const Text('Keluhan'),
              value: 'Keluhan',
              groupValue: _jenisFeedback,
              onChanged: (v) => setState(() => _jenisFeedback = v!),
            ),
            SwitchListTile(
              title: const Text('Setuju Syarat & Ketentuan'),
              value: _setuju,
              onChanged: (v) => setState(() => _setuju = v),
            ),
            TextFormField(
              controller: _pesan,
              decoration: const InputDecoration(labelText: 'Pesan Tambahan'),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _submit,
              child: const Text('Simpan Feedback'),
            ),
          ],
        ),
      ),
    );
  }
}