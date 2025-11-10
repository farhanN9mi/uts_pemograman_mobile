import 'package:flutter/material.dart';
import 'model/feedback_item.dart';

class FeedbackListPage extends StatelessWidget {
  final List<FeedbackItem> data;

  const FeedbackListPage({super.key, this.data = const []});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Daftar Feedback')),
      body: data.isEmpty
          ? const Center(child: Text('Belum ada feedback'))
          : ListView.builder(
              itemCount: data.length,
              itemBuilder: (_, index) {
                final item = data[index];
                return Card(
                  margin: const EdgeInsets.all(8.0),
                  child: ListTile(
                    title: Text(item.nama),
                    subtitle: Text('${item.jenisFeedback} - ${item.fakultas}'),
                  ),
                );
              },
            ),
    );
  }
}
