// Ejercicio 12 - FraccionComparable (clase derivada de Fraccion)
//

class Fraccion {
  final int numerador;
  final int denominador;

  Fraccion._interno(this.numerador, this.denominador);

  factory Fraccion(int numerador, int denominador) {
    if (denominador == 0) throw ArgumentError('El denominador no puede ser 0');
    if (denominador < 0) {
      numerador = -numerador;
      denominador = -denominador;
    }
    return Fraccion._interno(numerador, denominador);
  }

  static int mcd(int a, int b) {
    a = a.abs();
    b = b.abs();
    while (b != 0) {
      final r = a % b;
      a = b;
      b = r;
    }
    return a;
  }

  Fraccion simplificar() {
    final d = mcd(numerador, denominador);
    if (d == 0) return this;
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
      Fraccion(numerador * o.numerador, denominador * o.denominador).simplificar();

  Fraccion dividir(Fraccion o) {
    if (o.numerador == 0) throw ArgumentError('No se puede dividir entre 0');
    return Fraccion(numerador * o.denominador, denominador * o.numerador)
        .simplificar();
  }

  @override
  String toString() => denominador == 1 ? '$numerador' : '$numerador/$denominador';
}

class FraccionComparable extends Fraccion {
  // La clase padre tiene un constructor factory, así que heredamos del
  // constructor generativo privado (_interno). Funciona porque ambas clases
  // están en el mismo archivo (misma librería).
  FraccionComparable._(super.numerador, super.denominador) : super._interno();

  factory FraccionComparable(int numerador, int denominador) {
    final f = Fraccion(numerador, denominador); // valida y normaliza el signo
    return FraccionComparable._(f.numerador, f.denominador);
  }

  factory FraccionComparable.desde(Fraccion f) =>
      FraccionComparable._(f.numerador, f.denominador);

  /// Negativo si this < otra, 0 si son iguales, positivo si this > otra.
  int _comparar(Fraccion otra) =>
      (numerador * otra.denominador).compareTo(otra.numerador * denominador);

  bool esMayorQue(Fraccion otra) => _comparar(otra) > 0;
  bool esMenorQue(Fraccion otra) => _comparar(otra) < 0;
  bool esIgualA(Fraccion otra) => _comparar(otra) == 0;
  bool esMayorOIgualQue(Fraccion otra) => _comparar(otra) >= 0;
  bool esMenorOIgualQue(Fraccion otra) => _comparar(otra) <= 0;
  bool esDistintoQue(Fraccion otra) => _comparar(otra) != 0;
}

void main() {
  final a = FraccionComparable(1, 2);
  final b = FraccionComparable(2, 4);
  final c = FraccionComparable(3, 4);

  print('$a > $c: ${a.esMayorQue(c)}'); // false
  print('$a < $c: ${a.esMenorQue(c)}'); // true
  print('$a == $b: ${a.esIgualA(b)}'); // true
  print('$a >= $b: ${a.esMayorOIgualQue(b)}'); // true
  print('$c <= $a: ${c.esMenorOIgualQue(a)}'); // false
  print('$a != $c: ${a.esDistintoQue(c)}'); // true

  final suma = FraccionComparable.desde(a.sumar(b)); // 1
  print('$a + $b = $suma, ¿mayor que $c? ${suma.esMayorQue(c)}'); // true
}
