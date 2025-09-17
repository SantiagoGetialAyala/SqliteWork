import 'package:flutter/material.dart';
import '../models/libro.dart';
import '../services/db_helper.dart';

class FormularioLibro extends StatefulWidget {
  final Libro? libro;
  const FormularioLibro({super.key, this.libro});

  @override
  State<FormularioLibro> createState() => _FormularioLibroState();
}

class _FormularioLibroState extends State<FormularioLibro> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController tituloCtrl;
  late TextEditingController autorCtrl;
  late TextEditingController anioCtrl;
  bool leido = false;

  @override
  void initState() {
    super.initState();
    tituloCtrl = TextEditingController(text: widget.libro?.titulo ?? "");
    autorCtrl = TextEditingController(text: widget.libro?.autor ?? "");
    anioCtrl = TextEditingController(text: widget.libro?.anio.toString() ?? "");
    leido = widget.libro?.leido == 1;
  }

  void guardar() async {
    if (_formKey.currentState!.validate()) {
      final nuevo = Libro(
        id: widget.libro?.id,
        titulo: tituloCtrl.text,
        autor: autorCtrl.text,
        anio: int.parse(anioCtrl.text),
        leido: leido ? 1 : 0,
      );
      if (widget.libro == null) {
        await DBHelper.insertarLibro(nuevo);
      } else {
        await DBHelper.actualizarLibro(nuevo);
      }
      Navigator.pop(context, true);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.libro == null ? "Nuevo Libro" : "Editar Libro")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: tituloCtrl,
                decoration: const InputDecoration(labelText: "Título"),
                validator: (v) => v!.isEmpty ? "Campo obligatorio" : null,
              ),
              TextFormField(
                controller: autorCtrl,
                decoration: const InputDecoration(labelText: "Autor"),
                validator: (v) => v!.isEmpty ? "Campo obligatorio" : null,
              ),
              TextFormField(
                controller: anioCtrl,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: "Año"),
                validator: (v) => v!.isEmpty ? "Campo obligatorio" : null,
              ),
              SwitchListTile(
                title: const Text("¿Leído?"),
                value: leido,
                onChanged: (val) => setState(() => leido = val),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: guardar,
                child: const Text("Guardar"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
