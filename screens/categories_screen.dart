import 'package:flutter/material.dart';
import 'products_screen.dart';

class CategoriesScreen extends StatelessWidget {
  const CategoriesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Categorías")),
      body: ListView(
        children: [
          ListTile(
            leading: const Icon(Icons.ac_unit),
            title: const Text("Refrigeración"),
            trailing: const Icon(Icons.arrow_forward_ios),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const ProductsScreen(
                    categoria: 'Refrigeración',
                  ),
                ),
              );
            },
          ),
          ListTile(
            leading: const Icon(Icons.local_fire_department),
            title: const Text("Cocina"),
            trailing: const Icon(Icons.arrow_forward_ios),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const ProductsScreen(
                    categoria: 'Cocina',
                  ),
                ),
              );
            },
          ),
          ListTile(
            leading: const Icon(Icons.local_laundry_service),
            title: const Text("Lavado"),
            trailing: const Icon(Icons.arrow_forward_ios),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const ProductsScreen(
                    categoria: 'Lavado',
                  ),
                ),
              );
            },
          ),
          ListTile(
            leading: const Icon(Icons.tv),
            title: const Text("Televisores"),
            trailing: const Icon(Icons.arrow_forward_ios),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const ProductsScreen(
                    categoria: 'Televisores',
                  ),
                ),
              );
            },
          ),
          ListTile(
            leading: const Icon(Icons.speaker),
            title: const Text("Audio"),
            trailing: const Icon(Icons.arrow_forward_ios),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const ProductsScreen(
                    categoria: 'Audio',
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}