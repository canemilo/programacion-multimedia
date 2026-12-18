// Ejercicio 6 - Refactorización del Vector generado por Gemini

import 'dart:math';

class Punto {
  double x;
  double y;
  double z;

  Punto(this.x, this.y, this.z);

  Punto copia() => Punto(x, y, z);

  void trasladarX(double dx) => x += dx;
  void trasladarY(double dy) => y += dy;
  void trasladarZ(double dz) => z += dz;

  @override
  String toString() => '($x, $y, $z)';
}

class Vector {
  Punto origen;
  Punto destino;

  // Constructor
  Vector(this.origen, this.destino);

  double get dx => destino.x - origen.x;
  double get dy => destino.y - origen.y;
  double get dz => destino.z - origen.z;

  // Producto escalar
  double productoEscalar(Vector otro) =>
      dx * otro.dx + dy * otro.dy + dz * otro.dz;

  // Multiplicar el vector por un escalar
  Vector multiplicarPorEscalar(double escalar) => Vector(
        origen.copia(),
        Punto(origen.x + dx * escalar, origen.y + dy * escalar,
            origen.z + dz * escalar),
      );

  // Suma de dos vectores
  Vector suma(Vector otro) => Vector(
        origen.copia(),
        Punto(destino.x + otro.dx, destino.y + otro.dy, destino.z + otro.dz),
      );

  // Módulo del vector (con la raíz que faltaba)
  double modulo() => sqrt(dx * dx + dy * dy + dz * dz);

  @override
  String toString() => 'Vector($origen -> $destino)';
}

void main() {
  final a = Vector(Punto(0, 0, 0), Punto(3, 4, 0));
  final b = Vector(Punto(1, 1, 1), Punto(2, 1, 1));

  print('a = $a');
  print('b = $b');
  print('a · b = ${a.productoEscalar(b)}'); // 3.0
  print('2a = ${a.multiplicarPorEscalar(2)}');
  print('a + b = ${a.suma(b)}');
  print('|a| = ${a.modulo()}'); // 5.0 (el original habría dado 25)
}
