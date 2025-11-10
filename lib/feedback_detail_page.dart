import 'package:flutter/material.dart';
import 'model/feedback_item.dart';

class FeedbackDetailPage extends StatelessWidget {
  final FeedbackItem item;

  const FeedbackDetailPage({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Detail Feedback')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Nama: ${item.nama}'),
            Text('NIM: ${item.nim}'),
            Text('Fakultas: ${item.fakultas}'),
            Text('Fasilitas: ${item.fasilitas.join(', ')}'),
            Text('Nilai Kepuasan: ${item.nilaiKepuasan}'),
            Text('Jenis Feedback: ${item.jenisFeedback}'),
            Text('Pesan: ${item.pesan}'),
            Text('Status Setuju: ${item.setuju ? "Ya" : "Tidak"}'),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Kembali'),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
              onPressed: () {
                showDialog(
                  context: context,
                  builder: (_) => AlertDialog(
                    title: const Text('Hapus Data'),
                    content: const Text('Yakin ingin menghapus data ini?'),
                    actions: [
                      TextButton(
                          onPressed: () => Navigator.pop(context),
                          child: const Text('Batal')),
                      TextButton(
                          onPressed: () {
                            Navigator.pop(context);
                            Navigator.pop(context);
                          },
                          child: const Text('Hapus')),
                    ],
                  ),
                );
              },
              child: const Text('Hapus'),
            ),
          ],
        ),
      ),
    );
  }
}