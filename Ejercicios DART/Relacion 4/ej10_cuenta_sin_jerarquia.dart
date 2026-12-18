// Ejercicio 10 - Cuenta sin jerarquía de clases
//

class CuentaBancaria {
  final String numeroCuenta;
  final String titular;

  /// Máximo saldo negativo permitido (0 = cuenta de débito).
  final double limiteNegativo;

  double _saldo = 0;
  int _numOperaciones = 0;

  CuentaBancaria(this.numeroCuenta, this.titular, {this.limiteNegativo = 0}) {
    if (limiteNegativo < 0) {
      throw ArgumentError('El límite no puede ser negativo');
    }
  }

  /// Constructores con nombre para que el código siga siendo legible.
  CuentaBancaria.debito(String numeroCuenta, String titular)
      : this(numeroCuenta, titular);

  CuentaBancaria.credito(String numeroCuenta, String titular, double limite)
      : this(numeroCuenta, titular, limiteNegativo: limite);

  double get saldo => _saldo;
  int get numOperaciones => _numOperaciones;
  bool get esCredito => limiteNegativo > 0;

  bool puedeExtraer(double cantidad) => _saldo - cantidad >= -limiteNegativo;

  void depositar(double cantidad) {
    if (cantidad <= 0) throw ArgumentError('Cantidad no válida');
    _saldo += cantidad;
    _numOperaciones++;
  }

  void extraer(double cantidad) {
    if (cantidad <= 0) throw ArgumentError('Cantidad no válida');
    if (!puedeExtraer(cantidad)) {
      throw StateError('Saldo insuficiente en la cuenta $numeroCuenta');
    }
    _saldo -= cantidad;
    _numOperaciones++;
  }

  void transferir(CuentaBancaria destino, double cantidad) {
    if (identical(this, destino)) {
      throw ArgumentError('No se puede transferir a la misma cuenta');
    }
    extraer(cantidad);
    destino.depositar(cantidad);
  }

  @override
  String toString() => '${esCredito ? "Crédito" : "Débito"} $numeroCuenta | '
      '$titular | Saldo: ${_saldo.toStringAsFixed(2)} € | Ops: $_numOperaciones';
}

void main() {
  final debito = CuentaBancaria.debito('ES01-0001', 'Ana');
  final credito = CuentaBancaria.credito('ES01-0002', 'Pedro', 500);

  debito.depositar(200);
  try {
    debito.extraer(300);
  } on StateError catch (e) {
    print(e.message);
  }

  credito.extraer(400);
  print(debito);
  print(credito);
}
