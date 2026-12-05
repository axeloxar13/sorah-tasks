String invertirPalabras(String texto) {
  final palabras = texto.split(' ');

  final invertidas = palabras.map((palabra) {
    return palabra.split('').reversed.join();
  }).toList();

  return invertidas.join(' ');
}