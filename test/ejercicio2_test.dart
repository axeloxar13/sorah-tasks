import 'package:flutter_test/flutter_test.dart';
import 'package:sorah_tasks/ejercicios/ejercicio2.dart';

void main() {
  test('Ejercicio 2: Filtrado de Números Pares Únicos', () {
    final resultado1 = filtrarParesUnicos([
      2, 7, 9, 12, 33, 15, 22, 12, 4
    ]);

    expect(resultado1, [2, 12, 22, 4]);

    final resultado2 = filtrarParesUnicos([
      1, 2, 3, 4, 5, 6, 7, 2, 4, 6, 8, 6
    ]);

    expect(resultado2, [2, 4, 6, 8]);
  });
}