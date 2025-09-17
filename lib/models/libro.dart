class Libro {
  final int? id;
  final String titulo;
  final String autor;
  final int anio;
  final int leido;

  Libro({
    this.id,
    required this.titulo,
    required this.autor,
    required this.anio,
    this.leido = 0,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'titulo': titulo,
      'autor': autor,
      'anio': anio,
      'leido': leido,
    };
  }

  factory Libro.fromMap(Map<String, dynamic> map) {
    return Libro(
      id: map['id'],
      titulo: map['titulo'],
      autor: map['autor'],
      anio: map['anio'],
      leido: map['leido'],
    );
  }
}
