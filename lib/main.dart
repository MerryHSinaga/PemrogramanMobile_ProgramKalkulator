import 'package:flutter/material.dart'; //mengambil semua widget dan utilitas dari paekt material deisgn 
//karna semua widget dasar kayak appbar text button berasal dari sini
import 'pages/login_page.dart';  // import halaman login, tanpa import ini loginpage itu tidak akan dikenal main.dart

void main() { //titik masuk dari aplikasi dart/flutter
  runApp(const MyApp()); //menempelkan widget root ke engine flutter dan memulai aplikasi
} 

class MyApp extends StatelessWidget {
  const MyApp({super.key}); 

  @override
  Widget build(BuildContext context) { //fungsi wajib utk widget, ui tree
    return MaterialApp( //widget pembugkus yg nyediain routing, tema, warna, title
      title: 'Aplikasi Matematika',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.deepPurple,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      home: const LoginPage(),
    );
  }
}
