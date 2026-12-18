// Ejercicio 2 - Clase Restaurant
//

class Restaurant {
  Restaurant({
    required this.name,
    required this.cuisine,
    required List<double> ratings,
  }) : _ratings = List<double>.from(ratings);

  final String name;
  final String cuisine;
  final List<double> _ratings;

  /// Copia de solo lectura para que nadie modifique la lista desde fuera.
  List<double> get ratings => List.unmodifiable(_ratings);

  /// Número de ratings.
  int get numRatings => _ratings.length;

  /// Añade un rating.
  void addRating(double rating) {
    _ratings.add(rating);
  }

  /// Añade varios ratings.
  void addRatings(Iterable<double> nuevos) {
    _ratings.addAll(nuevos);
  }

  /// Rating medio (null si todavía no hay ninguno).
  double? get avgRating {
    if (_ratings.isEmpty) return null;
    return _ratings.reduce((a, b) => a + b) / _ratings.length;
  }

  @override
  String toString() =>
      'Restaurant($name, $cuisine, ratings: $_ratings, media: ${avgRating?.toStringAsFixed(2) ?? "-"})';
}

void main() {
  final r = Restaurant(name: 'La Tasca', cuisine: 'Española', ratings: [4.0, 5.0]);
  print('Número de ratings: ${r.numRatings}');

  r.addRating(3.5);
  r.addRatings([4.5, 5.0, 2.0]);

  print('Número de ratings: ${r.numRatings}');
  print('Rating medio: ${r.avgRating!.toStringAsFixed(2)}');
  print(r);
}
