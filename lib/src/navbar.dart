import 'package:flutter/material.dart';
import 'inicio.screen.dart';
import 'buscar.screen.dart';
import 'perfil.screen.dart';
import 'notificaciones.screen.dart';
import 'ajustes.screen.dart';
import 'auth/login.screen.dart';
import 'vendedor/subir_producto.screen.dart'; // ✅ NUEVO IMPORT

class Navbar extends StatelessWidget {
  const Navbar({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          // DRAWERHEADER CORREGIDO (SIN OVERFLOW)
          Container(
            height: 140, // Altura fija
            decoration: const BoxDecoration(
              color: Colors.black,
            ),
            padding: const EdgeInsets.all(16.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const CircleAvatar(
                  radius: 22, // Reducido de 30 a 22
                  backgroundColor: Colors.white,
                  child: Icon(Icons.person, size: 25, color: Colors.black), // Reducido de 35 a 25
                ),
                const SizedBox(height: 8), // Reducido de 10 a 8
                const Text(
                  'Alex Zaruma', 
                  style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold), // Reducido de 18 a 16
                ),
                const Text(
                  'Premium Member', 
                  style: TextStyle(color: Colors.amber, fontSize: 10), // Reducido de 12 a 10
                ),
                const SizedBox(height: 2), // Reducido de 4 a 2
                const Text(
                  'ver perfil', 
                  style: TextStyle(color: Colors.grey, fontSize: 10), // Reducido de 12 a 10
                ),
              ],
            ),
          ),
          
          // Sección Principal
          const Padding(
            padding: EdgeInsets.only(left: 16, top: 8, bottom: 4),
            child: Text('PRINCIPAL', style: TextStyle(fontSize: 12, color: Colors.grey, fontWeight: FontWeight.bold)),
          ),
          _buildDrawerItem(Icons.home, 'Inicio', () {
            Navigator.pop(context);
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => const InicioScreen()),
            );
          }),
          _buildDrawerItem(Icons.search, 'Buscar', () {
            Navigator.pop(context);
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const BuscarScreen()),
            );
          }),
          
          // Sección Mi Cuenta
          const Padding(
            padding: EdgeInsets.only(left: 16, top: 16, bottom: 4),
            child: Text('MI CUENTA', style: TextStyle(fontSize: 12, color: Colors.grey, fontWeight: FontWeight.bold)),
          ),
          _buildDrawerItem(Icons.person, 'Mi Perfil', () {
            Navigator.pop(context);
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const PerfilScreen()),
            );
          }),
          // ✅ NUEVO ITEM: VENDER PRODUCTOS
          _buildDrawerItem(Icons.add_business, 'Vender Productos', () {
            Navigator.pop(context);
            Navigator.push(
              context,
             MaterialPageRoute(builder: (context) => SubirProductoScreen()),
            );
          }),
          _buildDrawerItem(Icons.shopping_bag, 'Mis Ventas', () {
            Navigator.pop(context);
            _mostrarMisVentas(context);
          }),
          _buildDrawerItem(Icons.favorite, 'Favoritos', () {
            Navigator.pop(context);
            _mostrarFavoritos(context);
          }),
          _buildDrawerItem(Icons.chat, 'Mensajes', () {
            Navigator.pop(context);
            _mostrarMensajes(context);
          }),
          _buildDrawerItem(Icons.receipt, 'Pedidos', () {
            Navigator.pop(context);
            _mostrarPedidos(context);
          }),
          
          // Sección Notificaciones
          const Padding(
            padding: EdgeInsets.only(left: 16, top: 16, bottom: 4),
            child: Text('NOTIFICACIONES', style: TextStyle(fontSize: 12, color: Colors.grey, fontWeight: FontWeight.bold)),
          ),
          _buildDrawerItem(Icons.notifications, 'Notificaciones', () {
            Navigator.pop(context);
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const NotificacionesScreen()),
            );
          }),
          
          // Sección Configuración
          const Padding(
            padding: EdgeInsets.only(left: 16, top: 16, bottom: 4),
            child: Text('CONFIGURACIÓN', style: TextStyle(fontSize: 12, color: Colors.grey, fontWeight: FontWeight.bold)),
          ),
          _buildDrawerItem(Icons.settings, 'Ajustes', () {
            Navigator.pop(context);
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const AjustesScreen()),
            );
          }),
          _buildDrawerItem(Icons.help, 'Ayuda y Soporte', () {
            Navigator.pop(context);
            _mostrarAyuda(context);
          }),
          _buildDrawerItem(Icons.shield, 'Privacidad', () {
            Navigator.pop(context);
            _mostrarPrivacidad(context);
          }),
          
          const Divider(),
          
          // Sección Cuenta - CORREGIDO
          _buildDrawerItem(Icons.logout, 'Cerrar Sesión', () {
            Navigator.pop(context);
            _mostrarConfirmacionCerrarSesion(context);
          }),
          
          // Información de versión
          const Padding(
            padding: EdgeInsets.all(16.0),
            child: Text(
              'StyleMarket v1.0.0',
              style: TextStyle(fontSize: 12, color: Colors.grey),
              textAlign: TextAlign.center,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDrawerItem(IconData icon, String title, VoidCallback onTap) {
    return ListTile(
      leading: Icon(icon, size: 22),
      title: Text(title, style: const TextStyle(fontSize: 14)),
      onTap: onTap,
    );
  }

  void _mostrarMisVentas(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Mostrando mis ventas')),
    );
  }

  void _mostrarFavoritos(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Mostrando favoritos')),
    );
  }

  void _mostrarMensajes(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Mostrando mensajes')),
    );
  }

  void _mostrarPedidos(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Mostrando pedidos')),
    );
  }

  void _mostrarAyuda(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Mostrando ayuda y soporte')),
    );
  }

  void _mostrarPrivacidad(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Mostrando política de privacidad')),
    );
  }

  // MÉTODO CORREGIDO - Ahora redirige al LoginScreen
  void _mostrarConfirmacionCerrarSesion(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Cerrar Sesión'),
          content: const Text('¿Estás seguro de que quieres cerrar sesión?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancelar'),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context); // Cerrar el diálogo
                // CORRECCIÓN: Redirigir al LoginScreen
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => const LoginScreen()),
                );
              },
              style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
              child: const Text('Cerrar Sesión', style: TextStyle(color: Colors.white)),
            ),
          ],
        );
      },
    );
  }
}