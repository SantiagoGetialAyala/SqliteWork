import 'package:flutter/material.dart';
import '../models/libro.dart';
import '../services/db_helper.dart';
import '../widgets/libro_item.dart';
import 'formulario_libro.dart';

class ListaLibros extends StatefulWidget {
  const ListaLibros({super.key});

  @override
  State<ListaLibros> createState() => _ListaLibrosState();
}

class _ListaLibrosState extends State<ListaLibros> {
  List<Libro> libros = [];

  @override
  void initState() {
    super.initState();
    cargarLibros();
  }

  void cargarLibros() async {
    final lista = await DBHelper.obtenerLibros();
    setState(() => libros = lista);
  }

  void eliminarLibro(int id) async {
    await DBHelper.eliminarLibro(id);
    cargarLibros();
  }

  void abrirFormulario({Libro? libro}) async {
    final resultado = await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => FormularioLibro(libro: libro)),
    );
    if (resultado == true) cargarLibros();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("📚 Biblioteca Personal")),
      body: ListView.builder(
        itemCount: libros.length,
        itemBuilder: (context, index) {
          final libro = libros[index];
          return LibroItem(
            libro: libro,
            onDelete: () => eliminarLibro(libro.id!),
            onEdit: () => abrirFormulario(libro: libro),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => abrirFormulario(),
        child: const Icon(Icons.add),
      ),
    );
  }
}
