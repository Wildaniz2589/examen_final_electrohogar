import 'package:flutter/material.dart';

// IMPORTS DE TODAS LAS PANTALLAS (TODOS JUNTOS ARRIBA)
import 'screens/login_screen.dart';
import 'screens/register_screen.dart';
import 'screens/home_screen.dart';
import 'screens/categories_screen.dart';
import 'screens/products_screen.dart';
import 'screens/product_detail_screen.dart';
import 'screens/crud_clientes_screen.dart';
import 'screens/contact_screen.dart';
import 'screens/about_screen.dart';
import 'screens/pedidos_screen.dart';

// Lista global donde se guardan reservas y pedidos
List<Map<String, dynamic>> pedidos = [];

void main() {
  runApp(const ExamenFinalApp());
}

class ExamenFinalApp extends StatelessWidget {
  const ExamenFinalApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Examen Final - ElectroHogar',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: false,
      ),

      // Pantalla inicial
      home: LoginScreen(),

      // Rutas nombradas 
      routes: {
        '/login': (_) => LoginScreen(),
        '/register': (_) => RegisterScreen(),
        '/home': (_) => HomeScreen(),
        '/categories': (_) => CategoriesScreen(),
        '/products': (_) => ProductsScreen(),
        '/details': (_) => ProductDetailScreen(
              producto: {
                'nombre': 'Producto ejemplo',
                'precio': 0,
                'descripcion': 'Demo',
                'imagen': 'assets/images/logo.png',
              },
            ),
        '/crud': (_) => CrudClientesScreen(),
        '/contact': (_) => ContactScreen(),
        '/about': (_) => AboutScreen(),
        '/pedidos': (_) => const PedidosScreen(),
      },
    );
  }
}