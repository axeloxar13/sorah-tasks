// Verifica si un número es primo
bool esPrimo(int numero) {
  if (numero < 2) return false;

  for (int i = 2; i * i <= numero; i++) {
    if (numero % i == 0) return false;
  }

  return true;
}

// Busca pares de primos gemelos (diferencia de 2) dentro del rango
List<List<int>> encontrarPrimosGemelos(int inicio, int fin) {
  final resultado = <List<int>>[];

  for (int numero = inicio; numero + 2 <= fin; numero++) {
    if (esPrimo(numero) && esPrimo(numero + 2)) {
      resultado.add([numero, numero + 2]);
    }
  }

  return resultado;
}