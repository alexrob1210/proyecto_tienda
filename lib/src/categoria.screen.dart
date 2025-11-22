import 'package:flutter/material.dart';
import 'vendedor/subir_producto.screen.dart'; // ✅ NUEVO IMPORT

class CategoriaScreen extends StatelessWidget {
  final String categoria;
  final List<String> subcategorias;
  
  const CategoriaScreen({
    super.key, 
    required this.categoria,
    this.subcategorias = const []
  });

  @override
  Widget build(BuildContext context) {
    final categoryData = _getCategoryData(categoria);

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: Text(categoria),
        backgroundColor: categoryData['color'] as Color,
        foregroundColor: Colors.white,
        // ✅ NUEVO - Botón para agregar producto
        actions: [
          IconButton(
            icon: const Icon(Icons.add_business),
            onPressed: () {
              Navigator.push(
                context, 
                MaterialPageRoute(builder: (context) => const SubirProductoScreen())
              );
            },
            tooltip: 'Vender producto',
          ),
        ],
      ),
      // ✅ NUEVO - Botón flotante para subir producto
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const SubirProductoScreen()),
          );
        },
        backgroundColor: categoryData['color'] as Color,
        foregroundColor: Colors.white,
        child: const Icon(Icons.add),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
      body: Container(
        color: (categoryData['color'] as Color).withOpacity(0.05),
        child: Column(
          children: [
            // Header de la categoría
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(30),
              decoration: BoxDecoration(
                color: categoryData['color'] as Color,
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(30),
                  bottomRight: Radius.circular(30),
                ),
              ),
              child: Column(
                children: [
                  Container(
                    width: 100,
                    height: 100,
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.2),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      categoryData['icon'] as IconData,
                      size: 50,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 20),
                  Text(
                    categoria,
                    style: const TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    _getCategoryDescription(categoria),
                    style: const TextStyle(
                      fontSize: 16,
                      color: Colors.white70,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 10),
                  // ✅ NUEVO - Botón para vender en esta categoría
                  ElevatedButton.icon(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const SubirProductoScreen()),
                      );
                    },
                    icon: const Icon(Icons.add, size: 18),
                    label: const Text('Vender en esta categoría'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: categoryData['color'] as Color,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    ),
                  ),
                ],
              ),
            ),
            
            // Lista de subcategorías
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 20),
                    const Text(
                      'Subcategorías',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Explora los productos disponibles o agrega los tuyos',
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey[600],
                      ),
                    ),
                    const SizedBox(height: 15),
                    
                    if (subcategorias.isNotEmpty)
                      Expanded(
                        child: ListView.builder(
                          itemCount: subcategorias.length,
                          itemBuilder: (context, index) {
                            return _buildSubcategoryItem(
                              context,
                              subcategorias[index],
                              categoryData['color'] as Color,
                            );
                          },
                        ),
                      )
                    else
                      Expanded(
                        child: Column(
                          children: [
                            // Mensaje cuando no hay subcategorías
                            Container(
                              margin: const EdgeInsets.only(bottom: 20),
                              padding: const EdgeInsets.all(16),
                              decoration: BoxDecoration(
                                color: Colors.grey[50],
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(color: Colors.grey[300]!),
                              ),
                              child: Column(
                                children: [
                                  Icon(
                                    Icons.inventory_2_outlined,
                                    size: 50,
                                    color: Colors.grey[400],
                                  ),
                                  const SizedBox(height: 12),
                                  const Text(
                                    'No hay productos en esta categoría',
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w500,
                                    ),
                                    textAlign: TextAlign.center,
                                  ),
                                  const SizedBox(height: 8),
                                  Text(
                                    'Sé el primero en agregar productos',
                                    style: TextStyle(
                                      fontSize: 14,
                                      color: Colors.grey[600],
                                    ),
                                    textAlign: TextAlign.center,
                                  ),
                                  const SizedBox(height: 16),
                                  ElevatedButton(
                                    onPressed: () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(builder: (context) => const SubirProductoScreen()),
                                      );
                                    },
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: categoryData['color'] as Color,
                                      foregroundColor: Colors.white,
                                    ),
                                    child: const Text('Agregar Primer Producto'),
                                  ),
                                ],
                              ),
                            ),
                            const Spacer(),
                          ],
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSubcategoryItem(BuildContext context, String subcategory, Color color) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 2,
      child: ListTile(
        leading: Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: color.withOpacity(0.2),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(
            Icons.arrow_forward_ios,
            size: 16,
            color: color,
          ),
        ),
        title: Text(
          subcategory,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w500,
          ),
        ),
        subtitle: Text(
          'Ver productos disponibles',
          style: TextStyle(
            fontSize: 12,
            color: Colors.grey[600],
          ),
        ),
        trailing: Icon(
          Icons.chevron_right,
          color: color,
        ),
        onTap: () {
          _mostrarProductosSubcategoria(context, subcategory, color);
        },
      ),
    );
  }

  void _mostrarProductosSubcategoria(BuildContext context, String subcategoria, Color color) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Explorando: $subcategoria'),
        backgroundColor: color,
        duration: const Duration(seconds: 1),
      ),
    );
  }

  Map<String, dynamic> _getCategoryData(String category) {
    switch (category) {
      case 'Hombre':
        return {
          'color': Colors.blue,
          'icon': Icons.man,
        };
      case 'Mujer':
        return {
          'color': Colors.pink,
          'icon': Icons.woman,
        };
      case 'Niño':
        return {
          'color': Colors.orange,
          'icon': Icons.child_care,
        };
      case 'Ofertas':
        return {
          'color': Colors.red,
          'icon': Icons.local_offer,
        };
      default:
        return {
          'color': Colors.grey,
          'icon': Icons.category,
        };
    }
  }

  String _getCategoryDescription(String category) {
    switch (category) {
      case 'Hombre':
        return 'Ropa, zapatos, deportes y accesorios para hombres';
      case 'Mujer':
        return 'Moda femenina: ropa, calzado, deportes y complementos';
      case 'Niño':
        return 'Ropa, zapatos y accesorios para niños y niñas';
      case 'Ofertas':
        return 'Descuentos especiales en todas las categorías';
      default:
        return 'Explora nuestra colección especial';
    }
  }
}