void main() {

// PRUEBAS
  print(generarEtiqueta("Playstation", "Xbox", "DESC10"));
  print(generarEtiqueta("Call of duty", "Gta VI"));
  print(generarEtiqueta("Macbook Pro"));

 
  print(potenciaRecursiva(2, 3)); 
  print(potenciaRecursiva(5, 0)); 
  print(potenciaRecursiva(3, 4)); 

// LISTA
  print("Precios con IVA (funcion anonima)");
  List<double> precios = [10.99, 25.50, 15.75, 30.00];
// FUNCION ANONIMA
  precios.forEach((precio) {
    double precioConIva = precio * 1.21;
    print(precioConIva);
  });
// FUNCION FLECHA
    print("\nPrecios con IVA (funcion flecha):");
  precios.forEach((precio) => print(precio * 1.21));

}

// 1. GENERAR ETIQUETA
String generarEtiqueta(String nombre, [String categoria = "General", String? descuento]) {
  String descuentoInfo = descuento != null ? "Con descuento $descuento" : "Sin descuento";
  return "Producto: $nombre, Categoría: $categoria, $descuentoInfo";
}


// 2. POTENCIA RECURSIVA
int potenciaRecursiva(int base, int exponente) {
  if (exponente == 0) {
    return 1;
  } else {
    return base * potenciaRecursiva(base, exponente - 1);
  }

}




