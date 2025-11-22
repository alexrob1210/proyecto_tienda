import 'package:flutter/material.dart';

class NotificacionesScreen extends StatelessWidget {
  const NotificacionesScreen({super.key});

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
        title: const Text('Notificaciones'),
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () {
              _mostrarConfiguracionNotificaciones(context);
            },
          ),
          IconButton(
            icon: const Icon(Icons.checklist),
            onPressed: () {
              _marcarTodasComoLeidas(context);
            },
          ),
        ],
      ),
      body: ListView(
        children: [
          _buildNotificationItem(
            'Nuevo mensaje',
            'Maria te envió un mensaje sobre "Camiseta Negra"',
            Icons.chat,
            '5 min',
            Colors.blue,
            false,
            () {
              _mostrarMensaje(context, 'Maria');
            },
          ),
          _buildNotificationItem(
            'Producto vendido',
            'Tu "Jeans Azul" ha sido vendido',
            Icons.shopping_bag,
            '1 hora',
            Colors.green,
            false,
            () {
              _mostrarDetalleVenta(context);
            },
          ),
          _buildNotificationItem(
            'Oferta recibida',
            'Carlos hizo una oferta por tus "Zapatos Deportivos"',
            Icons.local_offer,
            '2 horas',
            Colors.orange,
            true,
            () {
              _mostrarOferta(context);
            },
          ),
          _buildNotificationItem(
            'Producto favorito',
            'A 3 personas les gusta tu "Chaqueta de Cuero"',
            Icons.favorite,
            '5 horas',
            Colors.red,
            true,
            () {
              _mostrarLikes(context);
            },
          ),
          _buildNotificationItem(
            'Envío actualizado',
            'Tu pedido #12345 ha sido enviado',
            Icons.local_shipping,
            '1 día',
            Colors.purple,
            true,
            () {
              _mostrarSeguimientoEnvio(context);
            },
          ),
        ],
      ),
    );
  }

  Widget _buildNotificationItem(
    String title,
    String message,
    IconData icon,
    String time,
    Color color,
    bool isRead,
    VoidCallback onTap,
  ) {
    return Container(
      decoration: BoxDecoration(
        color: isRead ? Colors.white : Colors.blue[50],
        border: const Border(bottom: BorderSide(color: Colors.grey, width: 0.5)),
      ),
      child: ListTile(
        leading: Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: color.withOpacity(0.2),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Icon(icon, color: color, size: 20),
        ),
        title: Text(
          title,
          style: TextStyle(
            fontWeight: isRead ? FontWeight.normal : FontWeight.bold,
            color: isRead ? Colors.grey[600] : Colors.black,
          ),
        ),
        subtitle: Text(
          message,
          style: TextStyle(
            color: isRead ? Colors.grey : Colors.black87,
          ),
        ),
        trailing: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              time,
              style: const TextStyle(color: Colors.grey, fontSize: 12),
            ),
            if (!isRead)
              Container(
                margin: const EdgeInsets.only(top: 4),
                width: 8,
                height: 8,
                decoration: const BoxDecoration(
                  color: Colors.blue,
                  shape: BoxShape.circle,
                ),
              ),
          ],
        ),
        onTap: onTap,
      ),
    );
  }

  void _mostrarConfiguracionNotificaciones(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Configuración de Notificaciones'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SwitchListTile(
                title: const Text('Notificaciones push'),
                value: true,
                onChanged: (value) {},
              ),
              SwitchListTile(
                title: const Text('Notificaciones por email'),
                value: false,
                onChanged: (value) {},
              ),
              SwitchListTile(
                title: const Text('Notificaciones de mensajes'),
                value: true,
                onChanged: (value) {},
              ),
              SwitchListTile(
                title: const Text('Notificaciones de ventas'),
                value: true,
                onChanged: (value) {},
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancelar'),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Configuración guardada')),
                );
              },
              child: const Text('Guardar'),
            ),
          ],
        );
      },
    );
  }

  void _marcarTodasComoLeidas(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Todas las notificaciones marcadas como leídas')),
    );
  }

  void _mostrarMensaje(BuildContext context, String usuario) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Mostrando mensaje de $usuario')),
    );
  }

  void _mostrarDetalleVenta(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Mostrando detalle de venta')),
    );
  }

  void _mostrarOferta(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Mostrando oferta recibida')),
    );
  }

  void _mostrarLikes(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Mostrando likes del producto')),
    );
  }

  void _mostrarSeguimientoEnvio(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Mostrando seguimiento de envío')),
    );
  }
}