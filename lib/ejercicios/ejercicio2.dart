List<int> filtrarParesUnicos(List<int> numeros) {
  final resultado = <int>[];

  for (final numero in numeros) {
    // Solo nos interesan los pares que no hayamos agregado ya
    if (numero % 2 == 0 && !resultado.contains(numero)) {
      resultado.add(numero);
    }
  }

  return resultado;
}