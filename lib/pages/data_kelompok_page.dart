import 'package:flutter/material.dart';

class DataKelompokPage extends StatelessWidget {  // public class
  final List<Map<String, String>> kelompok;
  const DataKelompokPage({super.key, required this.kelompok});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Data Kelompok")),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: kelompok.length,
        separatorBuilder: (_, __) => const Divider(),
        itemBuilder: (context, index) {
          final mhs = kelompok[index];
          return ListTile(
            leading: const Icon(Icons.person, color: Colors.deepPurple),
            title: Text(mhs["nama"]!),
            subtitle: Text("NIM: ${mhs["nim"]}"),
          );
        },
      ),
    );
  }
}
