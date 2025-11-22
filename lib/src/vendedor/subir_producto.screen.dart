import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'dart:io';
import 'package:flutter/foundation.dart'; // Para kIsWeb
import 'dart:typed_data'; // Para web

class SubirProductoScreen extends StatefulWidget {
  const SubirProductoScreen({super.key});

  @override
  State<SubirProductoScreen> createState() => _SubirProductoScreenState();
}

class _SubirProductoScreenState extends State<SubirProductoScreen> {
  final _formKey = GlobalKey<FormState>();
  final ImagePicker _picker = ImagePicker();

  // Controladores para los campos del formulario
  final TextEditingController _nombreController = TextEditingController();
  final TextEditingController _descripcionController = TextEditingController();
  final TextEditingController _precioController = TextEditingController();
  final TextEditingController _stockController = TextEditingController();
  final TextEditingController _marcaController = TextEditingController();

  // Variables de estado
  String _categoriaSeleccionada = 'Ropa';
  String _subcategoriaSeleccionada = '';
  String _condicionProducto = 'Nuevo';
  String _tallaSeleccionada = 'M';
  List<XFile> _imagenesSeleccionadas = [];
  bool _isLoading = false;

  // Para web - almacenar bytes de imágenes
  List<Uint8List> _imagenesBytes = [];

  // Instancias de Firebase
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseStorage _storage = FirebaseStorage.instance;

  // Listas de opciones
  final List<String> _categorias = [
    'Ropa', 'Zapatos', 'Accesorios', 'Electrónicos', 
    'Hogar', 'Deportes', 'Belleza'
  ];

  final Map<String, List<String>> _subcategorias = {
    'Ropa': ['Camisetas', 'Pantalones', 'Vestidos', 'Chaquetas', 'Ropa interior'],
    'Zapatos': ['Deportivos', 'Formales', 'Sandalias', 'Botas', 'Tacones'],
    'Accesorios': ['Bolsos', 'Joyeria', 'Relojes', 'Gafas de sol', 'Cinturones'],
    'Electrónicos': ['Telefonos', 'Laptops', 'Tablets', 'Audifonos', 'Smartwatches'],
    'Hogar': ['Decoración', 'Cocina', 'Muebles', 'Iluminación', 'Textiles'],
    'Deportes': ['Fitness', 'Ciclismo', 'Natación', 'Camping', 'Deportes de equipo'],
    'Belleza': ['Maquillaje', 'Cuidado de la piel', 'Fragancias', 'Cuidado del cabello'],
  };

  final List<String> _tallasRopa = ['XS', 'S', 'M', 'L', 'XL', 'XXL'];
  final List<String> _condiciones = ['Nuevo', 'Como nuevo', 'Buen estado', 'Aceptable'];

  @override
  void initState() {
    super.initState();
    _subcategoriaSeleccionada = _subcategorias[_categorias[0]]!.first;
  }

  // ✅ MÉTODO MEJORADO PARA SELECCIONAR IMÁGENES
  Future<void> _seleccionarImagenes() async {
    try {
      final List<XFile>? imagenes = await _picker.pickMultiImage(
        maxWidth: 1200,
        maxHeight: 1200,
        imageQuality: 80,
      );

      if (imagenes != null && imagenes.isNotEmpty) {
        setState(() {
          _imagenesSeleccionadas.addAll(imagenes);
        });

        // Para web, cargar los bytes de las imágenes
        if (kIsWeb) {
          await _cargarImagenesBytes(imagenes);
        }
      }
    } catch (e) {
      _mostrarSnackBar('Error al seleccionar imágenes: $e');
    }
  }

  // ✅ MÉTODO MEJORADO PARA TOMAR FOTO
  Future<void> _tomarFoto() async {
    try {
      final XFile? foto = await _picker.pickImage(
        source: ImageSource.camera,
        maxWidth: 1200,
        maxHeight: 1200,
        imageQuality: 80,
      );

      if (foto != null) {
        setState(() {
          _imagenesSeleccionadas.add(foto);
        });

        // Para web, cargar los bytes
        if (kIsWeb) {
          await _cargarImagenesBytes([foto]);
        }
      }
    } catch (e) {
      _mostrarSnackBar('Error al tomar foto: $e');
    }
  }

  // ✅ NUEVO MÉTODO PARA CARGAR BYTES (WEB)
  Future<void> _cargarImagenesBytes(List<XFile> imagenes) async {
    for (var imagen in imagenes) {
      try {
        final bytes = await imagen.readAsBytes();
        _imagenesBytes.add(bytes);
      } catch (e) {
        print('Error cargando bytes: $e');
      }
    }
  }

  void _eliminarImagen(int index) {
    setState(() {
      _imagenesSeleccionadas.removeAt(index);
      if (kIsWeb && index < _imagenesBytes.length) {
        _imagenesBytes.removeAt(index);
      }
    });
  }

  void _mostrarSnackBar(String mensaje) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(mensaje),
        duration: const Duration(seconds: 3),
      ),
    );
  }

  // ✅ MÉTODO MEJORADO PARA SUBIR IMÁGENES
  Future<List<String>> _subirImagenes() async {
    List<String> urls = [];
    
    for (int i = 0; i < _imagenesSeleccionadas.length; i++) {
      try {
        String fileName = 'productos/${DateTime.now().millisecondsSinceEpoch}_$i.jpg';
        
        if (kIsWeb) {
          // ✅ PARA WEB - Subir desde bytes
          if (i < _imagenesBytes.length) {
            final metadata = SettableMetadata(
              contentType: 'image/jpeg',
            );
            TaskSnapshot snapshot = await _storage.ref(fileName)
                .putData(_imagenesBytes[i], metadata);
            String downloadUrl = await snapshot.ref.getDownloadURL();
            urls.add(downloadUrl);
          }
        } else {
          // ✅ PARA ANDROID - Subir desde archivo
          File file = File(_imagenesSeleccionadas[i].path);
          TaskSnapshot snapshot = await _storage.ref(fileName).putFile(file);
          String downloadUrl = await snapshot.ref.getDownloadURL();
          urls.add(downloadUrl);
        }
      } catch (e) {
        throw Exception('Error al subir imagen ${i + 1}: $e');
      }
    }
    
    return urls;
  }

  // ✅ WIDGET MEJORADO PARA MOSTRAR IMÁGENES
  Widget _buildVistaPreviaImagen(int index) {
    return Stack(
      children: [
        Container(
          width: 100,
          height: 100,
          margin: const EdgeInsets.only(right: 8),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            image: DecorationImage(
              image: _obtenerImageProvider(index),
              fit: BoxFit.cover,
            ),
          ),
        ),
        Positioned(
          top: 4,
          right: 4,
          child: CircleAvatar(
            radius: 12,
            backgroundColor: Colors.red,
            child: IconButton(
              padding: EdgeInsets.zero,
              icon: const Icon(Icons.close, size: 12, color: Colors.white),
              onPressed: _isLoading ? null : () => _eliminarImagen(index),
            ),
          ),
        ),
        if (index == 0)
          Positioned(
            bottom: 4,
            left: 4,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              decoration: BoxDecoration(
                color: Colors.blue,
                borderRadius: BorderRadius.circular(4),
              ),
              child: const Text(
                'Principal',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
      ],
    );
  }

  // ✅ NUEVO MÉTODO PARA OBTENER ImageProvider
  ImageProvider _obtenerImageProvider(int index) {
    if (kIsWeb) {
      // Para web: usar MemoryImage desde bytes
      return MemoryImage(_imagenesBytes[index]);
    } else {
      // Para Android: usar FileImage
      return FileImage(File(_imagenesSeleccionadas[index].path));
    }
  }

  // ✅ MÉTODO COMPLETO _buildSeccionImagenes
  Widget _buildSeccionImagenes() {
    return Card(
      margin: const EdgeInsets.all(16),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Imágenes del Producto',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              kIsWeb 
                ? 'Selecciona entre 1 y 5 imágenes (formato web)'
                : 'Selecciona entre 1 y 5 imágenes (primera imagen será la principal)',
              style: const TextStyle(
                fontSize: 14,
                color: Colors.grey,
              ),
            ),
            const SizedBox(height: 16),
            
            // Botones para agregar imágenes
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: _isLoading ? null : _seleccionarImagenes,
                    icon: const Icon(Icons.photo_library),
                    label: const Text('Galería'),
                  ),
                ),
                const SizedBox(width: 12),
                if (!kIsWeb) // En web no mostrar cámara o usar cámara web si es necesario
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: _isLoading ? null : _tomarFoto,
                    icon: const Icon(Icons.camera_alt),
                    label: const Text('Cámara'),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            
            // Vista previa de imágenes seleccionadas
            if (_imagenesSeleccionadas.isNotEmpty)
              SizedBox(
                height: 120,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: _imagenesSeleccionadas.length,
                  itemBuilder: (context, index) {
                    return _buildVistaPreviaImagen(index);
                  },
                ),
              )
            else
              Container(
                height: 120,
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey.shade300),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.photo_library, size: 40, color: Colors.grey),
                    SizedBox(height: 8),
                    Text(
                      kIsWeb ? 'Haz clic en Galería para seleccionar imágenes' 
                             : 'No hay imágenes seleccionadas',
                      style: TextStyle(color: Colors.grey),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }

  // ✅ MÉTODO _buildSeccionInformacion COMPLETO
  Widget _buildSeccionInformacion() {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Información del Producto',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            
            TextFormField(
              controller: _nombreController,
              enabled: !_isLoading,
              decoration: const InputDecoration(
                labelText: 'Nombre del producto',
                border: OutlineInputBorder(),
                hintText: 'Ej: Camiseta básica de algodón',
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Por favor ingresa el nombre del producto';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),
            
            TextFormField(
              controller: _marcaController,
              enabled: !_isLoading,
              decoration: const InputDecoration(
                labelText: 'Marca (opcional)',
                border: OutlineInputBorder(),
                hintText: 'Ej: Nike, Zara, etc.',
              ),
            ),
            const SizedBox(height: 16),
            
            TextFormField(
              controller: _descripcionController,
              enabled: !_isLoading,
              maxLines: 4,
              decoration: const InputDecoration(
                labelText: 'Descripción',
                border: OutlineInputBorder(),
                hintText: 'Describe tu producto...',
                alignLabelWithHint: true,
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Por favor ingresa una descripción';
                }
                if (value.length < 10) {
                  return 'La descripción debe tener al menos 10 caracteres';
                }
                return null;
              },
            ),
          ],
        ),
      ),
    );
  }

  // ✅ MÉTODO _buildSeccionCategoria COMPLETO
  Widget _buildSeccionCategoria() {
    return Card(
      margin: const EdgeInsets.all(16),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Categoría y Condición',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            
            // Categoría
            DropdownButtonFormField<String>(
              value: _categoriaSeleccionada,
              decoration: const InputDecoration(
                labelText: 'Categoría',
                border: OutlineInputBorder(),
              ),
              items: _categorias.map((String categoria) {
                return DropdownMenuItem<String>(
                  value: categoria,
                  child: Text(categoria),
                );
              }).toList(),
              onChanged: _isLoading ? null : (String? newValue) {
                setState(() {
                  _categoriaSeleccionada = newValue!;
                  _subcategoriaSeleccionada = _subcategorias[newValue]!.first;
                });
              },
            ),
            const SizedBox(height: 16),
            
            // Subcategoría
            DropdownButtonFormField<String>(
              value: _subcategoriaSeleccionada,
              decoration: const InputDecoration(
                labelText: 'Subcategoría',
                border: OutlineInputBorder(),
              ),
              items: _subcategorias[_categoriaSeleccionada]!.map((String subcategoria) {
                return DropdownMenuItem<String>(
                  value: subcategoria,
                  child: Text(subcategoria),
                );
              }).toList(),
              onChanged: _isLoading ? null : (String? newValue) {
                setState(() {
                  _subcategoriaSeleccionada = newValue!;
                });
              },
            ),
            const SizedBox(height: 16),
            
            // Condición
            DropdownButtonFormField<String>(
              value: _condicionProducto,
              decoration: const InputDecoration(
                labelText: 'Condición del producto',
                border: OutlineInputBorder(),
              ),
              items: _condiciones.map((String condicion) {
                return DropdownMenuItem<String>(
                  value: condicion,
                  child: Text(condicion),
                );
              }).toList(),
              onChanged: _isLoading ? null : (String? newValue) {
                setState(() {
                  _condicionProducto = newValue!;
                });
              },
            ),
            const SizedBox(height: 16),
            
            // Talla (solo para categoría Ropa)
            if (_categoriaSeleccionada == 'Ropa')
              DropdownButtonFormField<String>(
                value: _tallaSeleccionada,
                decoration: const InputDecoration(
                  labelText: 'Talla',
                  border: OutlineInputBorder(),
                ),
                items: _tallasRopa.map((String talla) {
                  return DropdownMenuItem<String>(
                    value: talla,
                    child: Text(talla),
                  );
                }).toList(),
                onChanged: _isLoading ? null : (String? newValue) {
                  setState(() {
                    _tallaSeleccionada = newValue!;
                  });
                },
              ),
          ],
        ),
      ),
    );
  }

  // ✅ MÉTODO _buildSeccionPrecioStock COMPLETO
  Widget _buildSeccionPrecioStock() {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Precio y Stock',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            
            Row(
              children: [
                Expanded(
                  child: TextFormField(
                    controller: _precioController,
                    enabled: !_isLoading,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      labelText: 'Precio',
                      border: OutlineInputBorder(),
                      prefixText: '\$ ',
                      hintText: '0.00',
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Por favor ingresa el precio';
                      }
                      if (double.tryParse(value) == null) {
                        return 'Por favor ingresa un precio válido';
                      }
                      return null;
                    },
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: TextFormField(
                    controller: _stockController,
                    enabled: !_isLoading,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      labelText: 'Stock disponible',
                      border: OutlineInputBorder(),
                      hintText: '0',
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Por favor ingresa el stock';
                      }
                      if (int.tryParse(value) == null) {
                        return 'Por favor ingresa un número válido';
                      }
                      return null;
                    },
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // ✅ MÉTODO _buildBotonPublicar COMPLETO
  Widget _buildBotonPublicar() {
    return Container(
      margin: const EdgeInsets.all(16),
      width: double.infinity,
      child: ElevatedButton(
        onPressed: _isLoading ? null : _publicarProducto,
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.black,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        child: _isLoading
            ? const SizedBox(
                width: 20,
                height: 20,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                ),
              )
            : const Text(
                'PUBLICAR PRODUCTO',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
      ),
    );
  }

  Future<void> _publicarProducto() async {
    if (_formKey.currentState!.validate()) {
      if (_imagenesSeleccionadas.isEmpty) {
        _mostrarSnackBar('Por favor, selecciona al menos una imagen');
        return;
      }

      setState(() {
        _isLoading = true;
      });

      try {
        // 1. Subir imágenes a Firebase Storage (método mejorado)
        List<String> imagenesUrls = await _subirImagenes();

        // 2. Obtener datos del usuario actual
        User? user = _auth.currentUser;
        if (user == null) {
          throw Exception('Usuario no autenticado');
        }

        // 3. Crear documento del producto en Firestore
        await _firestore.collection('productos').add({
          'nombre': _nombreController.text.trim(),
          'descripcion': _descripcionController.text.trim(),
          'precio': double.parse(_precioController.text),
          'stock': int.parse(_stockController.text),
          'marca': _marcaController.text.trim().isEmpty ? null : _marcaController.text.trim(),
          'categoria': _categoriaSeleccionada,
          'subcategoria': _subcategoriaSeleccionada,
          'condicion': _condicionProducto,
          'talla': _categoriaSeleccionada == 'Ropa' ? _tallaSeleccionada : null,
          'imagenes': imagenesUrls,
          'vendedorId': user.uid,
          'vendedorEmail': user.email,
          'fechaPublicacion': FieldValue.serverTimestamp(),
          'estado': 'activo',
          'visitas': 0,
          'likes': 0,
          'plataforma': kIsWeb ? 'web' : 'mobile', // Para tracking
        });

        // 4. Mostrar diálogo de éxito
        _mostrarDialogoExito();

      } catch (e) {
        _mostrarSnackBar('Error al publicar producto: $e');
      } finally {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  void _mostrarDialogoExito() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('¡Producto Publicado!'),
          content: const Text('Tu producto ha sido publicado exitosamente y ahora es visible para todos los usuarios.'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                Navigator.of(context).pop(); // Regresar a la pantalla anterior
              },
              child: const Text('Aceptar'),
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
        title: const Text('Vender Producto'),
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          children: [
            _buildSeccionImagenes(),
            _buildSeccionInformacion(),
            _buildSeccionCategoria(),
            _buildSeccionPrecioStock(),
            _buildBotonPublicar(),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _nombreController.dispose();
    _descripcionController.dispose();
    _precioController.dispose();
    _stockController.dispose();
    _marcaController.dispose();
    super.dispose();
  }
}