bool existeCombinacion(List<int> numeros, int objetivo) {
  bool buscar(int indice, int sumaActual, Set<int> usados, bool yaElegi) {
    // Si ya elegimos al menos un número y llegamos al objetivo, listo
    if (yaElegi && sumaActual == objetivo) return true;

    // Nos quedamos sin números y no encontramos nada
    if (indice >= numeros.length) return false;

    final numero = numeros[indice];

    // Probar incluyendo el número (siempre que no lo hayamos usado ya)
    if (!usados.contains(numero)) {
      usados.add(numero);

      if (buscar(indice + 1, sumaActual + numero, usados, true)) {
        return true;
      }

      // Backtracking: lo quitamos para probar otras combinaciones
      usados.remove(numero);
    }

    // Probar sin incluir este número
    return buscar(indice + 1, sumaActual, usados, yaElegi);
  }

  return buscar(0, 0, <int>{}, false);
}