// Ejercicio 13 - Mixin Comparable<T>
//

import 'dart:core' hide Comparable;

mixin Comparable<T> {
  /// Negativo si this < otro, 0 si son iguales, positivo si this > otro.
  int compararCon(T otro);

  bool esMayorQue(T otro) => compararCon(otro) > 0;
  bool esMenorQue(T otro) => compararCon(otro) < 0;
  bool esIgualA(T otro) => compararCon(otro) == 0;
  bool esMayorOIgualQue(T otro) => compararCon(otro) >= 0;
  bool esMenorOIgualQue(T otro) => compararCon(otro) <= 0;
  bool esDistintoQue(T otro) => compararCon(otro) != 0;
}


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

  @override
  String toString() => denominador == 1 ? '$numerador' : '$numerador/$denominador';
}

class FraccionComparable extends Fraccion with Comparable<Fraccion> {
  FraccionComparable._(super.numerador, super.denominador) : super._interno();

  factory FraccionComparable(int numerador, int denominador) {
    final f = Fraccion(numerador, denominador);
    return FraccionComparable._(f.numerador, f.denominador);
  }

  @override
  int compararCon(Fraccion otro) =>
      (numerador * otro.denominador).compareTo(otro.numerador * denominador);
}

class Producto with Comparable<Producto> {
  final String nombre;
  final double precio;

  Producto(this.nombre, this.precio);

  @override
  int compararCon(Producto otro) => precio.compareTo(otro.precio);

  @override
  String toString() => '$nombre (${precio.toStringAsFixed(2)} €)';
}

void main() {
  final a = FraccionComparable(1, 2);
  final b = FraccionComparable(2, 4);
  final c = FraccionComparable(3, 4);

  print('$a == $b: ${a.esIgualA(b)}'); // true
  print('$a < $c: ${a.esMenorQue(c)}'); // true
  print('$c >= $a: ${c.esMayorOIgualQue(a)}'); // true
  print('$a != $c: ${a.esDistintoQue(c)}'); // true

  final cafe = Producto('Café', 1.20);
  final te = Producto('Té', 1.50);
  print('$cafe más barato que $te: ${cafe.esMenorQue(te)}'); // true
  print('$te mayor que $cafe: ${te.esMayorQue(cafe)}'); // true
}
