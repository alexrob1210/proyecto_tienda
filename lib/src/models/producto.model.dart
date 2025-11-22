class Producto {
  final String id;
  final String nombre;
  final String descripcion;
  final double precio;
  final double? precioOriginal;
  final List<String> imagenes;
  final String categoria;
  final String subcategoria;
  final List<String> tallas;
  final List<String> colores;
  final String marca;
  final String condicion;
  final String material;
  final String genero;
  final int stock;
  final String vendedorId;
  final DateTime fechaPublicacion;
  final bool envioGratis;
  final double? costoEnvio;
  final String ubicacion;

  Producto({
    required this.id,
    required this.nombre,
    required this.descripcion,
    required this.precio,
    this.precioOriginal,
    required this.imagenes,
    required this.categoria,
    required this.subcategoria,
    required this.tallas,
    required this.colores,
    required this.marca,
    required this.condicion,
    required this.material,
    required this.genero,
    required this.stock,
    required this.vendedorId,
    required this.fechaPublicacion,
    this.envioGratis = false,
    this.costoEnvio,
    required this.ubicacion,
  });

  double? get descuento {
    if (precioOriginal != null && precioOriginal! > precio) {
      return ((precioOriginal! - precio) / precioOriginal!) * 100;
    }
    return null;
  }

  bool get enStock => stock > 0;
  String get precioFormateado => '\$$precio';
  String? get precioOriginalFormateado {
    return precioOriginal != null ? '\$$precioOriginal' : null;
  }
}