import 'package:flutter_test/flutter_test.dart';
import 'package:sorah_tasks/ejercicios/ejercicio4.dart';

void main() {
  group('Ejercicio 4: Combinación de suma objetivo', () {
    test('Ejemplo 1: Debe encontrar una combinación de 9', () {
      expect(
        existeCombinacion([2, 5, 8, 44, 1, 7], 9),
        true,
      );
    });

    test('Ejemplo 2: Debe encontrar una combinación de 12', () {
      expect(
        existeCombinacion([55, 3, 8, 11, 45, 1], 12),
        true,
      );
    });

    test('Ejemplo 3: No debe encontrar una combinación de 11', () {
      expect(
        existeCombinacion([4, 8, 48, 44, 1], 11),
        false,
      );
    });

    test('No debe reutilizar valores repetidos', () {
      expect(
        existeCombinacion([3, 3], 6),
        false,
      );
    });
  });
}