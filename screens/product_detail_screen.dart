import 'package:flutter/material.dart';
import '../main.dart'; // aquí está la lista global "pedidos"

class ProductDetailScreen extends StatelessWidget {
  final Map<String, dynamic> producto;

  const ProductDetailScreen({super.key, required this.producto});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Detalle del Producto'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Image.asset(producto['imagen'], height: 180),

            const SizedBox(height: 16),

            Text(
              producto['nombre'],
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            Text(
              '\$${producto['precio']}',
              style: const TextStyle(
                fontSize: 20,
                color: Colors.green,
              ),
            ),

            const SizedBox(height: 20),

            Text(
              producto['descripcion'],
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 16),
            ),

            const Spacer(),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(
                  child: const Text('Reservar'),
                  onPressed: () {
                    pedidos.add({
                      'tipo': 'Reserva',
                      'nombre': producto['nombre'],
                      'precio': producto['precio'],
                      'imagen': producto['imagen'],
                      'fecha': DateTime.now().toString(),
                    });

                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                            "Reserva guardada de ${producto['nombre']}"),
                      ),
                    );
                  },
                ),
                OutlinedButton(
                  child: const Text('Pedir ahora'),
                  onPressed: () {
                    pedidos.add({
                      'tipo': 'Pedido',
                      'nombre': producto['nombre'],
                      'precio': producto['precio'],
                      'imagen': producto['imagen'],
                      'fecha': DateTime.now().toString(),
                    });

                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content:
                            Text("Pedido guardado de ${producto['nombre']}"),
                      ),
                    );
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}