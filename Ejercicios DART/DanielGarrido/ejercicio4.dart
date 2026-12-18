import 'utilidades_texto.dart';
import 'dart:io';


void main() {

  // Prueba esMatriculaValida
  print("Matrícula válida: ${esMatriculaValida("1234 BCD")}");
  print("Matrícula válida: ${esMatriculaValida("1234-BCD")}");
  print("Matrícula válida: ${esMatriculaValida("12345 BCD")}");
  print("Matrícula válida: ${esMatriculaValida("1234 BCDX")}");

  // Prueba analizarFrase

  print("Analizar frase:");

  print('Introduce una frase:');
  String? frase = stdin.readLineSync();

  if (frase != null) {
    // Mostrar palabras en orden contrario
    List<String> palabras = frase.split(' ');
    String frasePalabrasInvertidas = palabras.reversed.join(' ');
    print('Frase con palabras en orden contrario: $frasePalabrasInvertidas');

    // Mostrar frase en orden inverso caracter a caracter
    String fraseCaracteresInvertidos = frase.split('').reversed.join('');
    print('Frase en orden inverso carácter a carácter: $fraseCaracteresInvertidos');

    // Comprobar si es un palndromo
    String fraseSinEspacios = frase.replaceAll(RegExp(r'\s+'), '').toLowerCase();
    String fraseReversa = fraseSinEspacios.split('').reversed.join('');
    
    if (fraseSinEspacios == fraseReversa) {
      print('La frase es un palíndromo.');
    } else {
      print('La frase no es un palíndromo.');
    }
  } else {
    print('No se ha introducido ninguna frase.');
  }
  
}