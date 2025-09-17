import 'package:flutter/material.dart';
import '../models/libro.dart';

class LibroItem extends StatelessWidget {
  final Libro libro;
  final VoidCallback onDelete;
  final VoidCallback onEdit;

  const LibroItem({
    super.key,
    required this.libro,
    required this.onDelete,
    required this.onEdit,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(libro.titulo),
      subtitle: Text("${libro.autor} - ${libro.anio}"),
      leading: Icon(
        libro.leido == 1 ? Icons.check_circle : Icons.book,
        color: libro.leido == 1 ? Colors.green : Colors.grey,
      ),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconButton(icon: const Icon(Icons.edit, color: Colors.blue), onPressed: onEdit),
          IconButton(icon: const Icon(Icons.delete, color: Colors.red), onPressed: onDelete),
        ],
      ),
    );
  }
}
