// Funciones comunes reutilizables en los ejercicios de la relación.

import 'dart:io';

/// Muestra [texto] y pide una opción hasta que se introduzca un número
/// entero entre [min] y [max] (ambos incluidos).
int menu(String texto, int min, int max) {
  int? opcion;
  do {
    print(texto);
    stdout.write('Elige una opción ($min-$max): ');
    opcion = int.tryParse(stdin.readLineSync() ?? '');
    if (opcion == null || opcion < min || opcion > max) {
      print('Opción no válida.');
      opcion = null;
    }
  } while (opcion == null);
  return opcion;
}
