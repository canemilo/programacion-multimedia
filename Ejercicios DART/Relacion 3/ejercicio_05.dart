/*
Para el caso inverso anterior, utilizaremos la función parse(): a partir de una serie de
Strings que representan en formato cadena datos de tipo int, double, etc… convertiremos
y asignaremos su contenido a variables de cada uno de estos tipos. ¿Qué ocurre con List,
Map, Enum, Set…? ¿Cómo deben convertirse en String?
Por otra parte, a la hora de convertir un double en String, existen opciones que permiten
controlar el formato. Investígalo
*/

import 'dart:convert';

enum Color { rojo, verde, azul }

void main() {
  // Convertir Strings a diferentes tipos de datos con parse()
  int num = int.parse('42');
  double pi = double.parse('3.14');
  bool verdadero = bool.parse('true');

  print('Número entero: $num');
  print('Número decimal: $pi');
  print('Booleano: $verdadero');

  String strNum = '100';
  String strDouble = '2.71828';

  print('Número entero desde String: ${int.parse(strNum)}');
  print('Número decimal desde String: ${double.parse(strDouble)}');

  // List, Map y Set no tienen parse(): para pasarlos a String y volver
  // se usa JSON (jsonEncode / jsonDecode) de la librería dart:convert.
  List<int> lista = [1, 2, 3];
  String listaString = jsonEncode(lista);
  List<int> listaRecuperada = List<int>.from(jsonDecode(listaString));
  print('List convertida a String: $listaString');
  print('List recuperada desde String: $listaRecuperada');

  Map<String, int> map = {'uno': 1, 'dos': 2, 'tres': 3};
  String mapString = jsonEncode(map);
  Map<String, int> mapRecuperado = Map<String, int>.from(jsonDecode(mapString));
  print('Map convertido a String: $mapString');
  print('Map recuperado desde String: $mapRecuperado');

  // Un Set no existe en JSON: se convierte a lista y de vuelta a Set.
  Set<String> set = {'a', 'b', 'c'};
  String setString = jsonEncode(set.toList());
  Set<String> setRecuperado = Set<String>.from(jsonDecode(setString));
  print('Set convertido a String: $setString');
  print('Set recuperado desde String: $setRecuperado');

  // Un Enum se convierte con .name y se recupera con values.byName()
  String colorString = Color.verde.name;
  Color colorRecuperado = Color.values.byName(colorString);
  print('Enum convertido a String: $colorString');
  print('Enum recuperado desde String: $colorRecuperado');

  // Opciones de formato al convertir un double en String
  double numero = 1234.56789;
  print('toString(): ${numero.toString()}');
  print('toStringAsFixed(2): ${numero.toStringAsFixed(2)}');
  print('toStringAsPrecision(3): ${numero.toStringAsPrecision(3)}');
  print('toStringAsExponential(2): ${numero.toStringAsExponential(2)}');
}
