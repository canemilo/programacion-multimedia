/*
Haz un pequeño programa en Dart al que le introduzcas una frase y una subcadena.
Buscará si está contenida en la frase, y en qué posición la encuentra por primera y última
vez
*/

import 'dart:io';

void main() {
  print('Introduce una frase:');
  String frase = stdin.readLineSync() ?? '';

  print('Introduce la subcadena a buscar:');
  String subcadena = stdin.readLineSync() ?? '';

  if (subcadena.isEmpty) {
    print('No se ha introducido ninguna subcadena.');
  } else if (frase.contains(subcadena)) {
    int primera = frase.indexOf(subcadena);
    int ultima = frase.lastIndexOf(subcadena);
    print('La subcadena "$subcadena" está contenida en la frase.');
    print('Primera posición: $primera');
    print('Última posición: $ultima');
  } else {
    print('La subcadena "$subcadena" no está contenida en la frase.');
  }
}
