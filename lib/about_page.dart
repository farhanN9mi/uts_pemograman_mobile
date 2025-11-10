import 'package:flutter/material.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('About')),
      body: const Center(
        child: Padding(
          padding: EdgeInsets.all(16.0),
          child: Text(
            'Campus Feedback App v1.0\n\n'
            'Aplikasi ini dibuat untuk mengumpulkan feedback mahasiswa mengenai fasilitas dan layanan kampus.',
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }
}
