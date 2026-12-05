class Task {
  final String id;
  final String titulo;
  final String descripcion;
  final bool completado;
  final DateTime fechaCreacion;

  Task({
    required this.id,
    required this.titulo,
    required this.descripcion,
    required this.completado,
    required this.fechaCreacion,
  });

  // Para guardar en SQLite
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'titulo': titulo,
      'descripcion': descripcion,
      'completado': completado ? 1 : 0,
      'fechaCreacion': fechaCreacion.toIso8601String(),
    };
  }

  // Reconstruir desde la fila de SQLite
  factory Task.fromMap(Map<String, dynamic> map) {
    return Task(
      id: map['id'] as String,
      titulo: map['titulo'] as String,
      descripcion: map['descripcion'] as String,
      completado: map['completado'] == 1,
      fechaCreacion: DateTime.parse(map['fechaCreacion'] as String),
    );
  }

  // Copia cambiando solo lo que nos interese
  Task copyWith({
    String? titulo,
    String? descripcion,
    bool? completado,
  }) {
    return Task(
      id: id,
      titulo: titulo ?? this.titulo,
      descripcion: descripcion ?? this.descripcion,
      completado: completado ?? this.completado,
      fechaCreacion: fechaCreacion,
    );
  }
}