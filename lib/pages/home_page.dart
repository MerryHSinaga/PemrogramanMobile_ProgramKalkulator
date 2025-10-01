import 'package:flutter/material.dart';
import 'login_page.dart';
import 'data_kelompok_page.dart';
import 'kalkulator_page.dart';
import 'ganjil_genap_page.dart';
import 'total_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  final List<Map<String, String>> kelompok = const [
    {"nama": "AMANDA NEYLA RUSY DIYANA", "nim": "124230044"},
    {"nama": "MERRY HELTY SINAGA", "nim": "124230062"},
    {"nama": "NIA FITRIANI ADHITAMA", "nim": "124230113"},
    {"nama": "EVA LUTHFIA RAMADHANI", "nim": "124230116"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Halo, Selamat Datang!"),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.exit_to_app),
            onPressed: () => Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (_) => const LoginPage()),
            ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: GridView.count(
          crossAxisCount: 2,
          mainAxisSpacing: 16,
          crossAxisSpacing: 16,
          children: [
            _menuCard(
              context,
              icon: Icons.group,
              color: Colors.blue,
              title: "Data Kelompok",
              page: DataKelompokPage(kelompok: kelompok), // public class
            ),
            _menuCard(
              context,
              icon: Icons.calculate,
              color: Colors.deepPurple,
              title: "Kalkulator",
              page: const KalkulatorPage(),
            ),
            _menuCard(
              context,
              icon: Icons.confirmation_number,
              color: Colors.orange,
              title: "Ganjil / Genap",
              page: const GanjilGenapPage(),
            ),
            _menuCard(
              context,
              icon: Icons.dialpad,
              color: Colors.green,
              title: "Jumlah Digit",
              page: const TotalPage(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _menuCard(
    BuildContext context, {
    required IconData icon,
    required String title,
    required Color color,
    required Widget page,
  }) {
    return InkWell(
      onTap: () =>
          Navigator.push(context, MaterialPageRoute(builder: (_) => page)),
      child: Card(
        elevation: 4,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 50, color: color),
              const SizedBox(height: 10),
              Text(
                title,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
