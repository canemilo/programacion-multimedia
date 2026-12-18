// Ejercicio 1 - Clase Persona

class Persona {
  final String nombre;
  final int edad;
  final double altura;

  Persona(this.nombre, this.edad, this.altura);

  /// Muestra la persona igual que el print del código original.
  void personaDescripcion() {
    print('Mi nombre es $nombre. Tengo $edad años, '
        'tengo $altura metros de altura.');
  }

  @override
  String toString() => 'Persona(nombre: $nombre, edad: $edad, altura: $altura)';
}

void main() {
  final andrea = Persona('Andrea', 36, 1.84);
  final luis = Persona('Luis', 28, 1.75);

  andrea.personaDescripcion();
  luis.personaDescripcion();

  print(andrea.toString());
  print(luis); // print llama a toString() automáticamente
}
