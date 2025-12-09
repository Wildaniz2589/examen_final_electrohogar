import 'package:flutter/material.dart';
import 'product_detail_screen.dart';

class ProductsScreen extends StatelessWidget {
  final String? categoria;

  const ProductsScreen({super.key, this.categoria});

  @override
  Widget build(BuildContext context) {
    // LISTA MAESTRA DE PRODUCTOS
    final List<Map<String, dynamic>> productos = [
      {
        'nombre': 'Refrigeradora Indurama',
        'precio': 475,
        'categoria': 'Refrigeración',
        'imagen': 'assets/images/refri.png',
        'descripcion': 'Refrigeradora Manija Frontal • Capacidad 381 Lt',
      },
      {
        'nombre': 'Cocina Indurama',
        'precio': 340,
        'categoria': 'Cocina',
        'imagen': 'assets/images/cocina.png',
        'descripcion': 'Cocina a gas de alta eficiencia.',
      },
      {
        'nombre': 'Lavadora LG',
        'precio': 850,
        'categoria': 'Lavado',
        'imagen': 'assets/images/lavadora.png',
        'descripcion': 'Lavadora de 15 Kg con tecnología Smart Inverter.',
      },
      {
        'nombre': 'Televisor LG',
        'precio': 520,
        'categoria': 'Televisores',
        'imagen': 'assets/images/tv.png',
        'descripcion': 'Smart TV 55 pulgadas • Full HD • Control por voz.',
      },
      {
        'nombre': 'Parlante LG',
        'precio': 420,
        'categoria': 'Audio',
        'imagen': 'assets/images/parlante.png',
        'descripcion': 'Parlante de alta potencia con Bluetooth.',
      },
    ];

    // SI VIENE CON CATEGORÍA → FILTRA
    final List<Map<String, dynamic>> productosFiltrados =
        categoria == null
            ? productos
            : productos
                .where((p) => p['categoria'] == categoria)
                .toList();

    return Scaffold(
      appBar: AppBar(
        title: Text(categoria ?? "Productos"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Center(
              child: Image.asset('assets/images/logo.png', height: 60),
            ),
            const SizedBox(height: 10),
            Text(
              categoria == null
                  ? 'LISTADO DE PRODUCTOS'
                  : 'Productos de $categoria',
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: ListView.builder(
                itemCount: productosFiltrados.length,
                itemBuilder: (context, index) {
                  final p = productosFiltrados[index];
                  return Card(
                    margin: const EdgeInsets.symmetric(vertical: 8),
                    child: ListTile(
                      leading: Image.asset(
                        p['imagen'] as String,
                        height: 50,
                      ),
                      title: Text(p['nombre'] as String),
                      subtitle: Text('\$${p['precio']}'),
                      trailing: ElevatedButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) =>
                                  ProductDetailScreen(producto: p),
                            ),
                          );
                        },
                        child: const Text('Ver detalles'),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}