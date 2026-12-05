import 'package:flutter/foundation.dart';

class ProcessingService {
  /// Procesa 100,000 registros en un isolate aparte para no bloquear la UI.
  Future<Map<String, dynamic>> procesarRegistros({
    int cantidad = 100000,
  }) async {
    return compute(_procesarEnSegundoPlano, cantidad);
  }
}

/// Se ejecuta fuera del hilo principal.
Map<String, dynamic> _procesarEnSegundoPlano(int cantidad) {
  int procesados = 0;
  int completados = 0;
  int pendientes = 0;

  for (int i = 1; i <= cantidad; i++) {
    // Registro de prueba
    final registro = {
      'id': i,
      'titulo': 'Tarea artificial $i',
      'completado': i % 2 == 0,
    };

    procesados++;

    if (registro['completado'] == true) {
      completados++;
    } else {
      pendientes++;
    }
  }

  return {
    'total': procesados,
    'completados': completados,
    'pendientes': pendientes,
  };
}