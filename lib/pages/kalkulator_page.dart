import 'package:flutter/material.dart';

class KalkulatorPage extends StatefulWidget {
  const KalkulatorPage({super.key});

  @override
  State<KalkulatorPage> createState() => _KalkulatorPageState();
}

class _KalkulatorPageState extends State<KalkulatorPage> {
  final TextEditingController _manualInput = TextEditingController();
  String hasil = "0";

  void _tekan(String value) {
    setState(() {
      if (value == "C") {
        _manualInput.clear();
        hasil = "0";
      } else if (value == "⌫") {
        if (_manualInput.text.isNotEmpty) {
          _manualInput.text = _manualInput.text.substring(
            0,
            _manualInput.text.length - 1,
          );
        }
      } else if (value == "=") {
        try {
          String exp = _manualInput.text
              .replaceAll("×", "*")
              .replaceAll("÷", "/");

          // cek apakah ada huruf di input
          if (RegExp(r'[a-zA-Z]').hasMatch(exp)) {
            hasil = "Input tidak valid, masukkan angka";
            return;
          }

          // ubah angka% → (angka/100)
          exp = exp.replaceAllMapped(RegExp(r'(\d+(\.\d+)?)%'), (match) {
            final angka = double.parse(match[1]!);
            return "(${angka / 100})";
          });

          hasil = _hitung(exp);
        } catch (e) {
          hasil = "Input tidak valid, masukkan angka";
        }
      } else {
        _manualInput.text += value;
      }
    });
  }

  String _hitung(String ekspresi) {
    try {
      // Regex baru: mendukung bilangan negatif & desimal
      final parser = RegExp(r'(-?\d+(\.\d+)?|[\+\-\*\/])');
      final tokens = parser
          .allMatches(ekspresi)
          .map((m) => m.group(0)!)
          .toList();

      if (tokens.length >= 3) {
        double a = double.parse(tokens[0]);
        String op = tokens[1];
        double b = double.parse(tokens[2]);

        double result = 0;
        switch (op) {
          case "+":
            result = a + b;
            break;
          case "-":
            result = a - b;
            break;
          case "*":
            result = a * b;
            break;
          case "/":
            if (b == 0) return "∞";
            result = a / b;
            break;
        }

        if (result % 1 == 0) {
          return result.toInt().toString();
        } else {
          return result.toString();
        }
      }
      return ekspresi;
    } catch (e) {
      return "Input tidak valid, masukkan angka";
    }
  }

  Widget _tombol(String text, {Color? color}) {
    return ElevatedButton(
      onPressed: () => _tekan(text),
      style: ElevatedButton.styleFrom(
        backgroundColor: color ?? Colors.deepPurple,
        foregroundColor: Colors.white,
        padding: const EdgeInsets.all(20),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(50)),
      ),
      child: Text(text, style: const TextStyle(fontSize: 22)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Kalkulator")),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              controller: _manualInput,
              textAlign: TextAlign.right,
              style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                hintText: "Masukkan angka...",
              ),
            ),
          ),
          Container(
            alignment: Alignment.centerRight,
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
            child: Text(
              hasil,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.deepPurple,
              ),
            ),
          ),

          Expanded(
            child: GridView.count(
              crossAxisCount: 4,
              padding: const EdgeInsets.all(8),
              children: [
                _tombol("C", color: Colors.red),
                _tombol("⌫", color: Colors.grey),
                _tombol("%", color: const Color.fromARGB(255, 72, 125, 17)),
                _tombol("÷", color: Colors.orange),
                _tombol("7"),
                _tombol("8"),
                _tombol("9"),
                _tombol("×", color: Colors.orange),
                _tombol("4"),
                _tombol("5"),
                _tombol("6"),
                _tombol("-", color: Colors.orange),
                _tombol("1"),
                _tombol("2"),
                _tombol("3"),
                _tombol("+", color: Colors.orange),
                _tombol("."),
                _tombol("0"),
                _tombol("000"),
                _tombol("=", color: Colors.green),
              ],
            ),
          ),
        ],
      ),
    );
  }
}