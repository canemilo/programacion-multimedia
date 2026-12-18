// Ejercicio 4 - Clase Punto

class Punto {
  double x;
  double y;
  double z;

  Punto(this.x, this.y, this.z);

  /// Traslación horizontal.
  void trasladarX(double dx) => x += dx;

  /// Traslación vertical.
  void trasladarY(double dy) => y += dy;

  /// Traslación en la cota.
  void trasladarZ(double dz) => z += dz;

  @override
  String toString() => '($x, $y, $z)';
}

void main() {
  final p = Punto(1, 2, 3);
  print(p); // (1.0, 2.0, 3.0)

  p.trasladarX(4);
  p.trasladarY(-2);
  p.trasladarZ(0.5);
  print(p); // (5.0, 0.0, 3.5)
}
