// Ejercicio 5 - Clase Vector usando la clase Punto
//

class Punto {
  double x;
  double y;
  double z;

  Punto(this.x, this.y, this.z);

  void trasladarX(double dx) => x += dx;
  void trasladarY(double dy) => y += dy;
  void trasladarZ(double dz) => z += dz;

  @override
  String toString() => '($x, $y, $z)';
}

class Vector {
  Punto inicio;
  Punto fin;

  Vector(this.inicio, this.fin);

  // Componentes del vector
  double get dx => fin.x - inicio.x;
  double get dy => fin.y - inicio.y;
  double get dz => fin.z - inicio.z;

  /// Traslación horizontal: se trasladan los dos puntos.
  void trasladarX(double d) {
    inicio.trasladarX(d);
    fin.trasladarX(d);
  }

  /// Traslación vertical.
  void trasladarY(double d) {
    inicio.trasladarY(d);
    fin.trasladarY(d);
  }

  /// Traslación en la cota.
  void trasladarZ(double d) {
    inicio.trasladarZ(d);
    fin.trasladarZ(d);
  }

  /// Producto de un escalar por el vector. Mantiene el mismo origen.
  Vector porEscalar(double k) => Vector(
        Punto(inicio.x, inicio.y, inicio.z),
        Punto(inicio.x + dx * k, inicio.y + dy * k, inicio.z + dz * k),
      );

  /// Suma con otro vector (regla del paralelogramo): mismo origen que este,
  /// y componentes la suma de las componentes.
  Vector sumar(Vector otro) => Vector(
        Punto(inicio.x, inicio.y, inicio.z),
        Punto(inicio.x + dx + otro.dx, inicio.y + dy + otro.dy,
            inicio.z + dz + otro.dz),
      );

  /// Producto vectorial a x b. Resultado con el mismo origen que este.
  ///   (ay*bz - az*by, az*bx - ax*bz, ax*by - ay*bx)
  Vector productoVectorial(Vector otro) {
    final cx = dy * otro.dz - dz * otro.dy;
    final cy = dz * otro.dx - dx * otro.dz;
    final cz = dx * otro.dy - dy * otro.dx;
    return Vector(
      Punto(inicio.x, inicio.y, inicio.z),
      Punto(inicio.x + cx, inicio.y + cy, inicio.z + cz),
    );
  }

  @override
  String toString() => 'Vector($inicio -> $fin) = <$dx, $dy, $dz>';
}

void main() {
  final v = Vector(Punto(0, 0, 0), Punto(1, 0, 0));
  final w = Vector(Punto(0, 0, 0), Punto(0, 1, 0));

  print(v);
  print(w);

  print('2 * v = ${v.porEscalar(2)}');
  print('v + w = ${v.sumar(w)}');
  print('v x w = ${v.productoVectorial(w)}'); // <0, 0, 1>

  v.trasladarX(3);
  v.trasladarY(1);
  v.trasladarZ(-2);
  print('v trasladado = $v'); // las componentes no cambian
}
