import 'package:flutter/material.dart';
import '../main.dart'; // para usar la lista global "pedidos"

class PedidosScreen extends StatelessWidget {
  const PedidosScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Mis pedidos y reservas"),
      ),
      body: pedidos.isEmpty
          ? const Center(
              child: Text(
                "No hay pedidos registrados",
                style: TextStyle(fontSize: 16),
              ),
            )
          : ListView.builder(
              itemCount: pedidos.length,
              itemBuilder: (context, index) {
                final p = pedidos[index];

                return Card(
                  margin: const EdgeInsets.symmetric(
                      horizontal: 12, vertical: 6),
                  child: ListTile(
                    leading: Image.asset(
                      p['imagen'],
                      height: 40,
                    ),
                    title: Text("${p['tipo']}: ${p['nombre']}"),
                    subtitle: Text("Precio: \$${p['precio']}"),
                  ),
                );
              },
            ),
    );
  }
}