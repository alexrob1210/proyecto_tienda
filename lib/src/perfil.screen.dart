import 'package:flutter/material.dart';
import 'ajustes.screen.dart';
import 'editar_perfil_screen.dart'; // Importa la nueva pantalla

class PerfilScreen extends StatelessWidget {
  const PerfilScreen({super.key});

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
        title: const Text('Mi Perfil'),
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            CircleAvatar(
              radius: 50,
              backgroundColor: Colors.grey[300],
              child: const Icon(Icons.person, size: 50, color: Colors.grey),
            ),
            const SizedBox(height: 16),
            const Text('Alex Zaruma', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            const Text('alex@stylemarket.com'),
            const SizedBox(height: 8),
            const Text('⭐ 4.8 (125 reviews)'),
            const SizedBox(height: 24),
            
            // Estadísticas (vacías por ahora)
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildStatItem('0', 'En venta'),
                _buildStatItem('0', 'Vendidos'),
                _buildStatItem('0', 'Favoritos'),
              ],
            ),
            const SizedBox(height: 24),
            
            // Menú de opciones - NUEVO BOTÓN EDITAR PERFIL
            _buildMenuOption(Icons.edit, 'Editar Perfil', () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const EditarPerfilScreen()),
              );
            }),
            _buildMenuOption(Icons.settings, 'Configuración', () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => AjustesScreen()),
              );
            }),
            _buildMenuOption(Icons.help, 'Ayuda', () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Centro de ayuda')),
              );
            }),
          ],
        ),
      ),
    );
  }

  Widget _buildStatItem(String value, String label) {
    return Column(
      children: [
        Text(value, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
        Text(label, style: const TextStyle(color: Colors.grey)),
      ],
    );
  }

  Widget _buildMenuOption(IconData icon, String text, VoidCallback onTap) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 4),
      child: ListTile(
        leading: Icon(icon, color: Colors.black),
        title: Text(text),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: onTap,
      ),
    );
  }
}