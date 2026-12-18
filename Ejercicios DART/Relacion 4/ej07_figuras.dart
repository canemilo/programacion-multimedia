// Ejercicio 7 - Figura, Cuadrado, Circulo y Triangulo
//

import 'dart:math';

abstract class Figura {
  double get area;
  double get perimetro;

  void printValores() {
    print('$runtimeType -> área: ${area.toStringAsFixed(2)}, '
        'perímetro: ${perimetro.toStringAsFixed(2)}');
  }
}

class Cuadrado extends Figura {
  Cuadrado(this.lado);
  final double lado;

  @override
  double get area => lado * lado;

  @override
  double get perimetro => 4 * lado;
}

class Circulo extends Figura {
  Circulo(this.radio);
  final double radio;

  @override
  double get area => pi * radio * radio;

  @override
  double get perimetro => 2 * pi * radio;
}

class Triangulo extends Figura {
  Triangulo(this.lado1, this.lado2, this.lado3) {
    // Desigualdad triangular: cada lado menor que la suma de los otros dos
    if (lado1 + lado2 <= lado3 ||
        lado1 + lado3 <= lado2 ||
        lado2 + lado3 <= lado1) {
      throw ArgumentError('Los lados $lado1, $lado2, $lado3 no forman un triángulo');
    }
  }

  final double lado1;
  final double lado2;
  final double lado3;

  @override
  double get perimetro => lado1 + lado2 + lado3;

  /// Área con la fórmula de Herón.
  @override
  double get area {
    final s = perimetro / 2;
    return sqrt(s * (s - lado1) * (s - lado2) * (s - lado3));
  }
}

void main() {
  final List<Figura> figuras = [
    Cuadrado(2),
    Circulo(1),
    Triangulo(3, 4, 5),
    Cuadrado(5),
    Circulo(2.5),
    Triangulo(2, 2, 2),
  ];

  for (final f in figuras) {
    f.printValores();
  }
}
