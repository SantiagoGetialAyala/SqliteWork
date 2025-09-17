import 'package:flutter/material.dart';
import 'screens/lista_libros.dart';

void main() {
  runApp(const BibliotecaApp());
}

class BibliotecaApp extends StatelessWidget {
  const BibliotecaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Biblioteca Personal',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const ListaLibros(),
    );
  }
}
