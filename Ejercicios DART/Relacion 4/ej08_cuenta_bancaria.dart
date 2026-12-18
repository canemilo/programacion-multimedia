// Ejercicio 8 - Clase CuentaBancaria

class CuentaBancaria {
  final String numeroCuenta;
  final String titular;
  double _saldo = 0;
  int _numOperaciones = 0;

  CuentaBancaria(this.numeroCuenta, this.titular);

  double get saldo => _saldo;
  int get numOperaciones => _numOperaciones;

  void depositar(double cantidad) {
    if (cantidad <= 0) {
      throw ArgumentError('La cantidad a depositar debe ser positiva');
    }
    _saldo += cantidad;
    _numOperaciones++;
  }

  void extraer(double cantidad) {
    if (cantidad <= 0) {
      throw ArgumentError('La cantidad a extraer debe ser positiva');
    }
    _saldo -= cantidad;
    _numOperaciones++;
  }

  /// Transfiere dinero de esta cuenta a [destino].
  void transferir(CuentaBancaria destino, double cantidad) {
    if (identical(this, destino)) {
      throw ArgumentError('No se puede transferir a la misma cuenta');
    }
    extraer(cantidad);
    destino.depositar(cantidad);
  }

  @override
  String toString() => 'Cuenta $numeroCuenta | Titular: $titular | '
      'Saldo: ${_saldo.toStringAsFixed(2)} € | Operaciones: $_numOperaciones';
}

void main() {
  final c1 = CuentaBancaria('ES01-0001', 'Ana');
  final c2 = CuentaBancaria('ES01-0002', 'Pedro');

  c1.depositar(500);
  c1.extraer(120);
  c1.transferir(c2, 100);

  print(c1); // saldo 280, 3 operaciones
  print(c2); // saldo 100, 1 operación
}
