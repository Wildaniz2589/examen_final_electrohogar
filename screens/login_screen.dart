import 'package:flutter/material.dart';
import 'home_screen.dart';
import 'register_screen.dart';

// Lista simple de usuarios 
List<Map<String, String>> usuarios = [
  {"correo": "admin@gmail.com", "password": "123"}
];

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController correoCtrl = TextEditingController();
  final TextEditingController passCtrl = TextEditingController();

  void iniciarSesion() {
    String correo = correoCtrl.text.trim();
    String pass = passCtrl.text.trim();

    // Buscar usuario
    final usuario = usuarios.firstWhere(
      (u) => u['correo'] == correo && u['password'] == pass,
      orElse: () => {},
    );

    if (usuario.isNotEmpty) {
      // LOGIN EXITOSO
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => HomeScreen()), // ← YA SIN const
      );
    } else {
      // ERROR
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Correo o contraseña incorrectos"),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(30),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset("assets/images/logo.png", height: 120),

            const SizedBox(height: 20),
            const Text(
              "INICIO DE SESIÓN",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 25),
            TextField(
              controller: correoCtrl,
              decoration: const InputDecoration(
                labelText: "Correo / Usuario",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 15),
            TextField(
              controller: passCtrl,
              obscureText: true,
              decoration: const InputDecoration(
                labelText: "Contraseña",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 25),

            ElevatedButton(
              onPressed: iniciarSesion,
              child: const Text("Iniciar sesión"),
            ),

            TextButton(
              onPressed: () {
                Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (_) => const RegisterScreen()));
              },
              child: const Text("Crear cuenta"),
            ),
          ],
        ),
      ),
    );
  }
}