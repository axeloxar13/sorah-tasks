
import 'ejercicios/ejercicio1.dart';
import 'ejercicios/ejercicio2.dart';
import 'ejercicios/ejercicio3.dart';
import 'ejercicios/ejercicio4.dart';

void main() {

  // EJERCICIO 1
  print('\nEJERCICIO 1: INVERTIR PALABRAS');

  String texto = 'Hola mundo Flutter';

  print('Entrada: $texto');
  print('Resultado: ${invertirPalabras(texto)}');

  // EJERCICIO 2
  print('\nEJERCICIO 2: FILTRAR PARES UNICOS');

  List<int> numeros = [2, 4, 2, 5, 6, 4, 8];

  print('Entrada: $numeros');
  print('Resultado: ${filtrarParesUnicos(numeros)}');

  // EJERCICIO 3
  print('\nEJERCICIO 3: PRIMOS GEMELOS');

  print('Rango: 0 a 10');
  print('Resultado: ${encontrarPrimosGemelos(0, 10)}');

  print('\nRango: 100 a 150');
  print('Resultado: ${encontrarPrimosGemelos(100, 150)}');

  print('\nRango: 700 a 800');
  print('Resultado: ${encontrarPrimosGemelos(700, 800)}');

  // EJERCICIO 4
  print('\nEJERCICIO 4: COMBINACION DE SUMA');

  List<int> caso1 = [2, 5, 8, 44, 1, 7];
  List<int> caso2 = [55, 3, 8, 11, 45, 1];
  List<int> caso3 = [4, 8, 48, 44, 1];

  print('Entrada: $caso1 | Objetivo: 9');
  print('Resultado: ${existeCombinacion(caso1, 9)}');

  print('\nEntrada: $caso2 | Objetivo: 12');
  print('Resultado: ${existeCombinacion(caso2, 12)}');

  print('\nEntrada: $caso3 | Objetivo: 11');
  print('Resultado: ${existeCombinacion(caso3, 11)}');

}
