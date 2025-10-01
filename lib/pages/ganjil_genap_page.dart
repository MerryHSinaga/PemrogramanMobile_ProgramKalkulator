import 'package:flutter/material.dart';

class GanjilGenapPage extends StatefulWidget {
  const GanjilGenapPage({super.key});

  @override
  State<GanjilGenapPage> createState() => _GanjilGenapPageState();
}

class _GanjilGenapPageState extends State<GanjilGenapPage> {
  final input = TextEditingController();
  String hasil = "";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Cek Ganjil / Genap")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: input,
              keyboardType: TextInputType.number,
              style: const TextStyle(fontSize: 22),
              decoration: InputDecoration(
                labelText: "Masukkan angka",
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                prefixIcon: const Icon(Icons.dialpad),
              ),
            ),
            const SizedBox(height: 25),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  final angka = int.tryParse(input.text);
                  if (angka == null) {
                    hasil = "Input tidak valid!";
                  } else if (angka % 2 == 0) {
                    hasil = "$angka adalah Genap";
                  } else {
                    hasil = "$angka adalah Ganjil";
                  }
                });
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orange,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                textStyle: const TextStyle(fontSize: 18),
              ),
              child: const Text("Cek"),
            ),
            const SizedBox(height: 25),
            Text(
              hasil,
              style: const TextStyle(
                  fontSize: 22, fontWeight: FontWeight.bold, color: Colors.orange),
            ),
          ],
        ),
      ),
    );
  }
}
