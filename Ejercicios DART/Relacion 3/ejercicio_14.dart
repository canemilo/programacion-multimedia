/*
Haremos lo mismo con las funciones aplicables a un Map: isEmpty, isNotEmpty,
containsKey, remove, putIfAbsent, y los atributos entries, values, keys, length. y el
siguiente Map inicial:
Map<String,String> grupo Whatsapp = { ‘Pepe’: ‘111111111’,
‘María’:’222222222’,
’Ana’:’3333333’}
1. incluir persona
2. eliminar persona
3. buscar persona
4. mostrar componentes grupo
5. salir


*/
import 'dart:io';
void main() {
  Map<String, String> grupoWhatsapp = {
    'Pepe': '111111111',
    'María': '222222222',
    'Ana': '3333333'
  };

  while (true) {
    print('\n=== MENÚ ===');
    print('1. Incluir persona');
    print('2. Eliminar persona');
    print('3. Buscar persona');
    print('4. Mostrar componentes del grupo');
    print('5. Salir');
    print('Elige una opción:');

    String? opcion = stdin.readLineSync();

    switch (opcion) {
      case '1':
        print('Introduce el nombre de la persona a incluir:');
        String? nombre = stdin.readLineSync();
        if (nombre != null && nombre.isNotEmpty) {
          if (grupoWhatsapp.containsKey(nombre)) {
            print('$nombre ya está en el grupo.');
          } else {
            print('Introduce el número de teléfono de $nombre:');
            String? telefono = stdin.readLineSync();
            if (telefono != null && telefono.isNotEmpty) {
              grupoWhatsapp.putIfAbsent(nombre, () => telefono);
              print('$nombre ha sido añadido al grupo.');
            } else {
              print('Número de teléfono no válido.');
            }
          }
        } else {
          print('Nombre no válido.');
        }
        break;
      case '2':
        print('Introduce el nombre de la persona a eliminar:');
        String? nombre = stdin.readLineSync();
        if (nombre != null && nombre.isNotEmpty) {
          if (grupoWhatsapp.remove(nombre) != null) {
            print('$nombre ha sido eliminado del grupo.');
          } else {
            print('$nombre no se encuentra en el grupo.');
          }
        } else {
          print('Nombre no válido.');
        }
        break;
      case '3':
        print('Introduce el nombre de la persona a buscar:');
        String? nombre = stdin.readLineSync();
        if (nombre != null && nombre.isNotEmpty) {
          if (grupoWhatsapp.containsKey(nombre)) {
            print('$nombre está en el grupo con el número ${grupoWhatsapp[nombre]}.');
          } else {
            print('$nombre no se encuentra en el grupo.');
          }
        } else {
          print('Nombre no válido.');
        }
        break;
      case '4':
        if (grupoWhatsapp.isNotEmpty) {
          print('Componentes del grupo:');
          grupoWhatsapp.forEach((nombre, telefono) {
            print('$nombre: $telefono');
          });
        } else {
          print('El grupo está vacío.');
        }
        break;
      case '5':
        print('Saliendo del programa...');
        return;
      default:
        print('Opción no válida. Por favor, elige una opción del 1 al 5.');
    }
  }
}
