import 'package:flutter/material.dart';
import '../models/producto.model.dart';
import '../services/favoritos.service.dart';

class FavoritosScreen extends StatefulWidget {
  const FavoritosScreen({super.key});

  @override
  State<FavoritosScreen> createState() => _FavoritosScreenState();
}

class _FavoritosScreenState extends State<FavoritosScreen> {
  final FavoritosService _favoritosService = FavoritosService();
  late List<Producto> _productosFavoritos;

  @override
  void initState() {
    super.initState();
    _productosFavoritos = _favoritosService.favoritos;
  }

  void _eliminarFavorito(String productoId) {
    setState(() {
      _favoritosService.eliminarFavorito(productoId);
      _productosFavoritos = _favoritosService.favoritos;
    });
    
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Producto eliminado de favoritos'),
        backgroundColor: Colors.red,
      ),
    );
  }

  void _vaciarFavoritos() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Vaciar favoritos'),
          content: const Text('¿Estás seguro de que quieres eliminar todos los productos de tus favoritos?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancelar'),
            ),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  _favoritosService.vaciarFavoritos();
                  _productosFavoritos = _favoritosService.favoritos;
                });
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Todos los favoritos han sido eliminados'),
                    backgroundColor: Colors.red,
                  ),
                );
              },
              style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
              child: const Text('Vaciar todo', style: TextStyle(color: Colors.white)),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mis Favoritos'),
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        actions: [
          if (_productosFavoritos.isNotEmpty)
            IconButton(
              icon: const Icon(Icons.delete_sweep),
              onPressed: _vaciarFavoritos,
              tooltip: 'Vaciar favoritos',
            ),
        ],
      ),
      body: _productosFavoritos.isEmpty
          ? _buildEmptyState()
          : _buildListaFavoritos(),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.favorite_border,
            size: 80,
            color: Colors.grey[400],
          ),
          const SizedBox(height: 20),
          const Text(
            'No tienes favoritos',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.grey,
            ),
          ),
          const SizedBox(height: 12),
          const Text(
            'Agrega productos a tus favoritos\npara verlos aquí',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 16,
              color: Colors.grey,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildListaFavoritos() {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(16),
          color: Colors.grey[50],
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '${_productosFavoritos.length} producto${_productosFavoritos.length != 1 ? 's' : ''} en favoritos',
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.grey,
                ),
              ),
              TextButton(
                onPressed: _vaciarFavoritos,
                child: const Text(
                  'Vaciar todo',
                  style: TextStyle(color: Colors.red),
                ),
              ),
            ],
          ),
        ),
        
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: _productosFavoritos.length,
            itemBuilder: (context, index) {
              final producto = _productosFavoritos[index];
              return _buildItemFavorito(producto);
            },
          ),
        ),
      ],
    );
  }

  Widget _buildItemFavorito(Producto producto) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 2,
      child: ListTile(
        contentPadding: const EdgeInsets.all(12),
        leading: Container(
          width: 60,
          height: 60,
          decoration: BoxDecoration(
            color: Colors.grey[200],
            borderRadius: BorderRadius.circular(8),
            image: const DecorationImage(
              image: AssetImage('assets/placeholder_product.jpg'),
              fit: BoxFit.cover,
            ),
          ),
        ),
        title: Text(
          producto.nombre,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 4),
            Text(
              producto.marca,
              style: TextStyle(
                color: Colors.grey[600],
                fontSize: 14,
              ),
            ),
            const SizedBox(height: 4),
            Row(
              children: [
                Text(
                  producto.precioFormateado,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                    color: Colors.black,
                  ),
                ),
                if (producto.precioOriginal != null) ...[
                  const SizedBox(width: 8),
                  Text(
                    producto.precioOriginalFormateado!,
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey[500],
                      decoration: TextDecoration.lineThrough,
                    ),
                  ),
                ],
              ],
            ),
          ],
        ),
        trailing: IconButton(
          icon: const Icon(Icons.favorite, color: Colors.red),
          onPressed: () => _eliminarFavorito(producto.id),
        ),
      ),
    );
  }
}