import '../models/producto.model.dart';

class FavoritosService {
  static final FavoritosService _instance = FavoritosService._internal();
  factory FavoritosService() => _instance;
  FavoritosService._internal();

  final List<Producto> _favoritos = [];

  List<Producto> get favoritos => List.unmodifiable(_favoritos);

  void agregarFavorito(Producto producto) {
    if (!_favoritos.any((p) => p.id == producto.id)) {
      _favoritos.add(producto);
    }
  }

  void eliminarFavorito(String productoId) {
    _favoritos.removeWhere((producto) => producto.id == productoId);
  }

  void toggleFavorito(Producto producto) {
    if (_favoritos.any((p) => p.id == producto.id)) {
      eliminarFavorito(producto.id);
    } else {
      agregarFavorito(producto);
    }
  }

  bool esFavorito(String productoId) {
    return _favoritos.any((producto) => producto.id == productoId);
  }

  void vaciarFavoritos() {
    _favoritos.clear();
  }

  int get cantidad => _favoritos.length;
}