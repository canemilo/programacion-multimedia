import 'dart:core';


// Funcion esMatriculaValida con regext 4 dígitos seguidos de un sespacio o guion opcional y 3 letras mayúsculas
bool esMatriculaValida(String matricula) {
  RegExp regex = RegExp(r'^\d{4}[- ]?[A-Z]{3}$');
  return regex.hasMatch(matricula);
}


// FUNCION RECORD 



// No he podido continuar con la funcion Record porque tengo un error type 'Record' que no sé resolver 
/*

Record<String, bool> analizarFrase(String frase) {
  String fraseInvertida = frase.split(' ').reversed.join(' ');
  String fraseSinEspacios = frase.replaceAll(' ', '').toLowerCase();
  String fraseInvertidaSinEspacios = fraseInvertida.replaceAll(' ', '').toLowerCase();
  bool esPalindromo = fraseSinEspacios == fraseInvertidaSinEspacios;
  return (fraseInvertida, esPalindromo);
}


*/



