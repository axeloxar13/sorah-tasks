import 'package:flutter_test/flutter_test.dart';
import 'package:sorah_tasks/ejercicios/ejercicio1.dart';

void main() {
  test('Ejercicio 1: Inversión de Palabras Respetando el Orden', () {
    expect(
      invertirPalabras('Hola soy una cadena'),
      'aloH yos anu anedac',
    );

    expect(
      invertirPalabras('Programando ando'),
      'odnamargorP odna',
    );

    expect(
      invertirPalabras('Concatenación'),
      'nóicanetacnoC',
    );
  });
}