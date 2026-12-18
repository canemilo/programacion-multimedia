// Ejercicio 9 - CuentaBancaria abstracta con CuentaDebito y CuentaCredito
//

abstract class CuentaBancaria {
  final String numeroCuenta;
  final String titular;
  double _saldo = 0;
  int _numOperaciones = 0;

  CuentaBancaria(this.numeroCuenta, this.titular);

  double get saldo => _saldo;
  int get numOperaciones => _numOperaciones;

  /// Cada tipo de cuenta decide si permite extraer esa cantidad.
  bool puedeExtraer(double cantidad);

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
    if (!puedeExtraer(cantidad)) {
      throw StateError('Operación denegada: no se pueden extraer '
          '${cantidad.toStringAsFixed(2)} € de la cuenta $numeroCuenta');
    }
    _saldo -= cantidad;
    _numOperaciones++;
  }

  void transferir(CuentaBancaria destino, double cantidad) {
    if (identical(this, destino)) {
      throw ArgumentError('No se puede transferir a la misma cuenta');
    }
    extraer(cantidad); // si falla, no se deposita nada
    destino.depositar(cantidad);
  }

  @override
  String toString() => '$runtimeType $numeroCuenta | Titular: $titular | '
      'Saldo: ${_saldo.toStringAsFixed(2)} € | Operaciones: $_numOperaciones';
}

class CuentaDebito extends CuentaBancaria {
  CuentaDebito(super.numeroCuenta, super.titular);

  @override
  bool puedeExtraer(double cantidad) => cantidad <= saldo;
}

class CuentaCredito extends CuentaBancaria {
  /// Máximo saldo negativo permitido (en positivo, p. ej. 1000 = -1000 €).
  final double limiteCredito;

  CuentaCredito(super.numeroCuenta, super.titular, {this.limiteCredito = 1000}) {
    if (limiteCredito < 0) {
      throw ArgumentError('El límite de crédito no puede ser negativo');
    }
  }

  @override
  bool puedeExtraer(double cantidad) => saldo - cantidad >= -limiteCredito;

  @override
  String toString() => '${super.toString()} | Límite: -${limiteCredito.toStringAsFixed(2)} €';
}

void main() {
  final debito = CuentaDebito('ES01-0001', 'Ana');
  final credito = CuentaCredito('ES01-0002', 'Pedro', limiteCredito: 500);

  debito.depositar(200);
  print(debito);

  try {
    debito.extraer(300); // no hay saldo suficiente
  } on StateError catch (e) {
    print(e.message);
  }

  credito.depositar(100);
  credito.extraer(400); // queda en -300, permitido
  print(credito);

  try {
    credito.extraer(300); // quedaría en -600, supera el límite
  } on StateError catch (e) {
    print(e.message);
  }

  debito.transferir(credito, 150);
  print(debito);
  print(credito);
}
