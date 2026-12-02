class Producto {
  final int? id;
  final String nombre;
  final String descripcion;
  final double precio;
  final int cantidad;

  const Producto({
    this.id,
    required this.nombre,
    required this.descripcion,
    required this.precio,
    required this.cantidad,
  });

  /// Convierte el objeto Producto a un `Map<String, dynamic>` para insertarlo o actualizarlo en SQLite.
  Map<String, dynamic> toMap() {
    final map = <String, dynamic>{
      'nombre': nombre,
      'descripcion': descripcion,
      'precio': precio,
      'cantidad': cantidad,
    };
    if (id != null) {
      map['id'] = id;
    }
    return map;
  }

  /// Crea una instancia de Producto a partir de un `Map<String, dynamic>` devuelto por SQLite.
  factory Producto.fromMap(Map<String, dynamic> map) {
    return Producto(
      id: map['id'] as int?,
      nombre: map['nombre'] as String? ?? '',
      descripcion: map['descripcion'] as String? ?? '',
      precio: (map['precio'] as num).toDouble(),
      cantidad: (map['cantidad'] as num).toInt(),
    );
  }

  /// Devuelve una copia del Producto modificando únicamente los campos indicados.
  Producto copyWith({
    int? id,
    String? nombre,
    String? descripcion,
    double? precio,
    int? cantidad,
  }) {
    return Producto(
      id: id ?? this.id,
      nombre: nombre ?? this.nombre,
      descripcion: descripcion ?? this.descripcion,
      precio: precio ?? this.precio,
      cantidad: cantidad ?? this.cantidad,
    );
  }
}
