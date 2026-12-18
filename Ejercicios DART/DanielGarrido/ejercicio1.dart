import 'dart:io';

// PRUEBAS
void main() { 
  
  // tasas de cambio
  const double usdAEuro = 1.08;
  const double gbpAEuro = 0.85;
  const double jpyAEuro = 162.5;

  print("Introduce un importe en euros:");
  String? inputImporte = stdin.readLineSync();

  
// comprobamos que el importe no sea null o este vacio
  if (inputImporte == null || inputImporte.isEmpty) {
    print("Operacion terminada.");
    return;
  }

  try {
    double importe = double.parse(inputImporte);
  // Comprobamos que el importe de el usuario sea positivo
    if (importe <= 0) {
      throw Exception("El importe debe ser un número positivo.");
    }

    print("Introduce el cdigo de la divisa destino (USD, EUR, GBP, JPY):");
    String? inputDivisa = stdin.readLineSync(); // lo utilizamos para leer estilo a java como un ENUM


// comprobamos que la divisa no sea null o este vacio 
    if (inputDivisa == null || inputDivisa.isEmpty) {
      throw Exception("El código de la divisa no puede estar vacío.");
    }
// el resultado que vamos a utilizar
    double resultado = 0.0;


// TIPOS DE CAMBIO SEGUN LA DIVISA ELEGIDA
    switch (inputDivisa.toUpperCase()) {
      case "USD":
        resultado = importe * usdAEuro;
        break;
      case "GBP":
        resultado = importe * gbpAEuro;
        break;
      case "JPY":
        resultado = importe * jpyAEuro;
        break;
      default:
        throw Exception("Codigo de divisa invalidop.");
    }


// RESULTADOS
    print("El resultado de la conversion es: ${resultado.toStringAsFixed(2)}");
  } catch (e) {
    print("Error capturado : $e");
  } finally {
    print("Operación terminada.");
  }
}