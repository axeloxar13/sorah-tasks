import 'package:flutter_test/flutter_test.dart';
import 'package:sorah_tasks/ejercicios/ejercicio3.dart';

void main() {
  group('Ejercicio 3: Primos gemelos en rango', () {
    test('Encontrar primos gemelos entre 0 y 10', () {
      final resultado = encontrarPrimosGemelos(0, 10);

      expect(resultado, [
        [3, 5],
        [5, 7],
      ]);
    });

    test('Encontrar primos gemelos entre 100 y 150', () {
      final resultado = encontrarPrimosGemelos(100, 150);

      expect(resultado, [
        [101, 103],
        [107, 109],
        [137, 139],
      ]);
    });

    test('No encontrar primos gemelos entre 700 y 800', () {
      final resultado = encontrarPrimosGemelos(700, 800);

      expect(resultado, isEmpty);
    });
  });
}