import 'package:flutter/material.dart';
import 'categories_screen.dart';
import 'products_screen.dart';
import 'contact_screen.dart';
import 'crud_clientes_screen.dart';
import 'pedidos_screen.dart';

class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("ElectroHogar+"),

        actions: [
          //Botón para abrir CRUD Clientes
          IconButton(
            icon: const Icon(Icons.people),
            tooltip: "Clientes",
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const CrudClientesScreen()),
              );
            },
          ),

          //Botón para ver Pedidos (nuevo)
          IconButton(
            icon: const Icon(Icons.receipt_long),
            tooltip: "Pedidos",
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const PedidosScreen()),
              );
            },
          ),

          //Botón para cerrar sesión
          IconButton(
            icon: const Icon(Icons.logout),
            tooltip: "Cerrar sesión",
            onPressed: () {
              Navigator.pushReplacementNamed(context, '/login');
            },
          ),
        ],

        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(text: 'Categorías', icon: Icon(Icons.category)),
            Tab(text: 'Productos', icon: Icon(Icons.shopping_cart)),
            Tab(text: 'Contacto', icon: Icon(Icons.contact_mail)),
          ],
        ),
      ),

      body: TabBarView(
        controller: _tabController,
        children: const [
          CategoriesScreen(),
          ProductsScreen(),
          ContactScreen(),
        ],
      ),
    );
  }
}