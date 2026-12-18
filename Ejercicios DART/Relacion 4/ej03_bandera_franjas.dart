// Ejercicio 3 - Clase BanderaFranjas
//

enum Orientacion { horizontal, vertical }

class BanderaFranjas {
  Orientacion orientacion;
  List<String> franjas;
  String? nombre; // país u organización, puede ser nulo

  BanderaFranjas({
    required this.orientacion,
    required List<String> franjas,
    this.nombre,
  }) : franjas = List<String>.from(franjas);

  /// Muestra la bandera por pantalla con el nombre de los colores.
  void mostrar() {
    print('Bandera de ${nombre ?? "(sin nombre)"} - ${orientacion.name}');
    if (orientacion == Orientacion.horizontal) {
      // Cada franja es una fila
      final ancho = franjas.map((c) => c.length).reduce((a, b) => a > b ? a : b) + 4;
      for (final color in franjas) {
        print('|${color.padRight(ancho - 2).padLeft(ancho)}|');
      }
    } else {
      // Cada franja es una columna; se repite en varias filas
      final fila = franjas.map((c) => c.padRight(10)).join('|');
      for (var i = 0; i < 3; i++) {
        print('|$fila|');
      }
    }
    print('');
  }

  // Comparación de listas elemento a elemento (equivalente a listEquals)
  static bool _listasIguales(List<String> a, List<String> b) {
    if (a.length != b.length) return false;
    for (var i = 0; i < a.length; i++) {
      if (a[i] != b[i]) return false;
    }
    return true;
  }

  /// Dos banderas son idénticas si tienen la misma orientación y las
  /// mismas franjas en el mismo orden (el nombre no se tiene en cuenta).
  bool esIdenticaA(BanderaFranjas otra) =>
      orientacion == otra.orientacion && _listasIguales(franjas, otra.franjas);

  /// Mismas franjas pero en orientación distinta.
  bool mismasFranjasDistintaOrientacion(BanderaFranjas otra) =>
      orientacion != otra.orientacion && _listasIguales(franjas, otra.franjas);

  /// Invierte el orden de los colores.
  void invertirColores() {
    franjas = franjas.reversed.toList();
  }

  /// Invierte la orientación de las franjas.
  void invertirOrientacion() {
    orientacion = orientacion == Orientacion.horizontal
        ? Orientacion.vertical
        : Orientacion.horizontal;
  }

  @override
  String toString() => 'BanderaFranjas(${nombre ?? "-"}, ${orientacion.name}, $franjas)';
}

void main() {
  final francia = BanderaFranjas(
      orientacion: Orientacion.vertical,
      franjas: ['azul', 'blanco', 'rojo'],
      nombre: 'Francia');
  final paisesBajos = BanderaFranjas(
      orientacion: Orientacion.horizontal,
      franjas: ['rojo', 'blanco', 'azul'],
      nombre: 'Países Bajos');
  final copia = BanderaFranjas(
      orientacion: Orientacion.vertical, franjas: ['azul', 'blanco', 'rojo']);

  francia.mostrar();
  paisesBajos.mostrar();

  print('Francia == copia: ${francia.esIdenticaA(copia)}'); // true
  print('Francia == P. Bajos: ${francia.esIdenticaA(paisesBajos)}'); // false

  paisesBajos.invertirColores(); // azul, blanco, rojo (horizontal)
  print('Tras invertir colores: $paisesBajos');
  print('Mismas franjas, distinta orientación: '
      '${francia.mismasFranjasDistintaOrientacion(paisesBajos)}'); // true

  paisesBajos.invertirOrientacion();
  print('Tras invertir orientación: $paisesBajos');
  print('Ahora idénticas: ${francia.esIdenticaA(paisesBajos)}'); // true
}
