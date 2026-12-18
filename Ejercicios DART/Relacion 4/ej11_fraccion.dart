// Ejercicio 11 - Clase Fraccion

class Fraccion {
  final int numerador;
  final int denominador;

  Fraccion._interno(this.numerador, this.denominador);

  factory Fraccion(int numerador, int denominador) {
    if (denominador == 0) {
      throw ArgumentError('El denominador no puede ser 0');
    }
    // Normalizar el signo: el denominador siempre positivo
    if (denominador < 0) {
      numerador = -numerador;
      denominador = -denominador;
    }
    return Fraccion._interno(numerador, denominador);
  }

  /// Máximo común divisor (algoritmo de Euclides).
  static int mcd(int a, int b) {
    a = a.abs();
    b = b.abs();
    while (b != 0) {
      final resto = a % b;
      a = b;
      b = resto;
    }
    return a;
  }

  Fraccion simplificar() {
    final d = mcd(numerador, denominador);
    if (d == 0) return this; // solo si numerador y denominador fueran 0
    return Fraccion(numerador ~/ d, denominador ~/ d);
  }

  Fraccion sumar(Fraccion o) => Fraccion(
          numerador * o.denominador + o.numerador * denominador,
          denominador * o.denominador)
      .simplificar();

  Fraccion restar(Fraccion o) => Fraccion(
          numerador * o.denominador - o.numerador * denominador,
          denominador * o.denominador)
      .simplificar();

  Fraccion multiplicar(Fraccion o) =>
      Fraccion(numerador * o.numerador, denominador * o.denominador)
          .simplificar();

  Fraccion dividir(Fraccion o) {
    if (o.numerador == 0) {
      throw ArgumentError('No se puede dividir entre 0');
    }
    return Fraccion(numerador * o.denominador, denominador * o.numerador)
        .simplificar();
  }

  @override
  String toString() => denominador == 1 ? '$numerador' : '$numerador/$denominador';
}

void main() {
  final a = Fraccion(1, 2);
  final b = Fraccion(3, 4);

  print('$a + $b = ${a.sumar(b)}'); // 5/4
  print('$a - $b = ${a.restar(b)}'); // -1/4
  print('$a * $b = ${a.multiplicar(b)}'); // 3/8
  print('$a / $b = ${a.dividir(b)}'); // 2/3
  print('6/-8 simplificada = ${Fraccion(6, -8).simplificar()}'); // -3/4
  print('mcd(48, 18) = ${Fraccion.mcd(48, 18)}'); // 6
}
