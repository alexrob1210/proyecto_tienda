import 'package:flutter/material.dart';

class AjustesScreen extends StatefulWidget {
  const AjustesScreen({super.key});

  @override
  State<AjustesScreen> createState() => _AjustesScreenState();
}

class _AjustesScreenState extends State<AjustesScreen> {
  bool _notifications = true;
  bool _emailUpdates = false;
  bool _darkMode = false;
  bool _location = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: const Text('Configuración'),
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
      ),
      body: ListView(
        children: [
          // Preferencias de notificación
          const Padding(
            padding: EdgeInsets.all(16.0),
            child: Text(
              'PREFERENCIAS DE NOTIFICACIÓN',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.grey),
            ),
          ),
          _buildSettingSwitch(
            'Notificaciones push',
            'Recibir notificaciones de mensajes y ventas',
            _notifications,
            (value) => setState(() => _notifications = value),
          ),
          _buildSettingSwitch(
            'Actualizaciones por email',
            'Recibir novedades y promociones por correo',
            _emailUpdates,
            (value) => setState(() => _emailUpdates = value),
          ),

          // Apariencia
          const Padding(
            padding: EdgeInsets.all(16.0),
            child: Text(
              'APARIENCIA',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.grey),
            ),
          ),
          _buildSettingSwitch(
            'Modo oscuro',
            'Activar tema oscuro en la aplicación',
            _darkMode,
            (value) => setState(() => _darkMode = value),
          ),

          // Privacidad y ubicación
          const Padding(
            padding: EdgeInsets.all(16.0),
            child: Text(
              'PRIVACIDAD Y UBICACIÓN',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.grey),
            ),
          ),
          _buildSettingSwitch(
            'Compartir ubicación',
            'Permitir acceso a tu ubicación para envíos',
            _location,
            (value) => setState(() => _location = value),
          ),
          _buildSettingOption(Icons.lock, 'Privacidad y seguridad', () {
            _mostrarPrivacidad(context);
          }),

          // Acerca de
          const Padding(
            padding: EdgeInsets.all(16.0),
            child: Text(
              'ACERCA DE',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.grey),
            ),
          ),
          _buildSettingOption(Icons.help, 'Centro de ayuda', () {
            _mostrarCentroAyuda(context);
          }),
          _buildSettingOption(Icons.description, 'Términos y condiciones', () {
            _mostrarTerminosCondiciones(context);
          }),
          _buildSettingOption(Icons.security, 'Política de privacidad', () {
            _mostrarPoliticaPrivacidad(context);
          }),
          _buildSettingOption(Icons.star, 'Calificar aplicación', () {
            _calificarAplicacion(context);
          }),
          _buildSettingOption(Icons.info, 'Acerca de StyleMarket', () {
            _mostrarAcercaDe(context);
          }),

          // Cerrar sesión
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: ElevatedButton(
              onPressed: () {
                _mostrarConfirmacionCerrarSesion(context);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
                minimumSize: const Size(double.infinity, 50),
              ),
              child: const Text('Cerrar Sesión'),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSettingSwitch(String title, String subtitle, bool value, Function(bool) onChanged) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      child: SwitchListTile(
        title: Text(title),
        subtitle: Text(subtitle),
        value: value,
        onChanged: onChanged,
      ),
    );
  }

  Widget _buildSettingOption(IconData icon, String text, VoidCallback onTap) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      child: ListTile(
        leading: Icon(icon),
        title: Text(text),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: onTap,
      ),
    );
  }

  void _mostrarPrivacidad(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Mostrando configuración de privacidad')),
    );
  }

  void _mostrarCentroAyuda(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Mostrando centro de ayuda')),
    );
  }

  void _mostrarTerminosCondiciones(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Mostrando términos y condiciones')),
    );
  }

  void _mostrarPoliticaPrivacidad(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Mostrando política de privacidad')),
    );
  }

  void _calificarAplicacion(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Redirigiendo para calificar la aplicación')),
    );
  }

  void _mostrarAcercaDe(BuildContext context) {
    showAboutDialog(
      context: context,
      applicationName: 'StyleMarket',
      applicationVersion: '1.0.0',
      applicationLegalese: '© 2024 StyleMarket. Todos los derechos reservados.',
      children: [
        const Text('Marketplace de ropa especializado en venta y compra de prendas de calidad.'),
      ],
    );
  }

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
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Sesión cerrada correctamente')),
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