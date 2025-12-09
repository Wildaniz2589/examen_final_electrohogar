import 'package:flutter/material.dart';

class CrudClientesScreen extends StatefulWidget {
  const CrudClientesScreen({super.key});

  @override
  State<CrudClientesScreen> createState() => _CrudClientesScreenState();
}

// LISTA DE CLIENTES EN MEMORIA
List<Map<String, String>> clientes = [];

class _CrudClientesScreenState extends State<CrudClientesScreen> {
  final cedulaCtrl = TextEditingController();
  final nombreCtrl = TextEditingController();
  final telefonoCtrl = TextEditingController();
  final direccionCtrl = TextEditingController();
  final ciudadCtrl = TextEditingController();

  // ---------------------- CREAR ----------------------
  void crearCliente() {
    if (cedulaCtrl.text.isEmpty ||
        nombreCtrl.text.isEmpty ||
        telefonoCtrl.text.isEmpty ||
        direccionCtrl.text.isEmpty ||
        ciudadCtrl.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Todos los campos son obligatorios"),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    setState(() {
      clientes.add({
        "cedula": cedulaCtrl.text,
        "nombre": nombreCtrl.text,
        "telefono": telefonoCtrl.text,
        "direccion": direccionCtrl.text,
        "ciudad": ciudadCtrl.text,
      });
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Cliente creado correctamente"),
        backgroundColor: Colors.green,
      ),
    );

    limpiarCampos();
  }

  // ---------------------- BUSCAR ----------------------
  void buscarCliente() {
    final cli = clientes.firstWhere(
      (c) => c["cedula"] == cedulaCtrl.text,
      orElse: () => {},
    );

    if (cli.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Cliente NO encontrado"),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    nombreCtrl.text = cli["nombre"]!;
    telefonoCtrl.text = cli["telefono"]!;
    direccionCtrl.text = cli["direccion"]!;
    ciudadCtrl.text = cli["ciudad"]!;

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Cliente encontrado"),
        backgroundColor: Colors.blue,
      ),
    );

    setState(() {});
  }

  // ---------------------- ACTUALIZAR ----------------------
  void actualizarCliente() {
    if (cedulaCtrl.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Debe ingresar la cédula para actualizar"),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    final index = clientes.indexWhere((c) => c["cedula"] == cedulaCtrl.text);

    if (index == -1) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Cliente NO encontrado"),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    if (nombreCtrl.text.isEmpty ||
        telefonoCtrl.text.isEmpty ||
        direccionCtrl.text.isEmpty ||
        ciudadCtrl.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Complete los datos para actualizar"),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    setState(() {
      clientes[index] = {
        "cedula": cedulaCtrl.text,
        "nombre": nombreCtrl.text,
        "telefono": telefonoCtrl.text,
        "direccion": direccionCtrl.text,
        "ciudad": ciudadCtrl.text,
      };
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Cliente actualizado"),
        backgroundColor: Colors.orange,
      ),
    );
  }

  // ---------------------- ELIMINAR ----------------------
  void eliminarCliente() {
    if (cedulaCtrl.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Ingrese una cédula para eliminar"),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    setState(() {
      clientes.removeWhere((c) => c["cedula"] == cedulaCtrl.text);
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Cliente eliminado"),
        backgroundColor: Colors.red,
      ),
    );

    limpiarCampos();
  }

  // ---------------------- LIMPIAR CAMPOS ----------------------
  void limpiarCampos() {
    cedulaCtrl.clear();
    nombreCtrl.clear();
    telefonoCtrl.clear();
    direccionCtrl.clear();
    ciudadCtrl.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('CRUD de Clientes')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            Image.asset('assets/images/logo.png', height: 80),

            const SizedBox(height: 20),

            campo("Cédula", cedulaCtrl),
            campo("Nombre", nombreCtrl),
            campo("Teléfono", telefonoCtrl),
            campo("Dirección", direccionCtrl),
            campo("Ciudad", ciudadCtrl),

            const SizedBox(height: 15),

            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: [
                boton("Crear", Colors.green, crearCliente),
                boton("Buscar", Colors.blue, buscarCliente),
                boton("Actualizar", Colors.orange, actualizarCliente),
                boton("Eliminar", Colors.red, eliminarCliente),
              ],
            ),

            const SizedBox(height: 25),
            mostrarListaClientes(),
          ],
        ),
      ),
    );
  }

  // ---------------------- WIDGETS ----------------------
  Widget campo(String label, TextEditingController ctrl) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: TextField(
        controller: ctrl,
        decoration: InputDecoration(
          labelText: label,
          border: const OutlineInputBorder(),
        ),
      ),
    );
  }

  Widget boton(String texto, Color color, VoidCallback accion) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(backgroundColor: color),
      onPressed: accion,
      child: Text(texto),
    );
  }

  Widget mostrarListaClientes() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Listado de clientes registrados:",
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 10),
        ...clientes.map((c) {
          return Card(
            child: ListTile(
              title: Text(c["nombre"]!),
              subtitle: Text("Cédula: ${c['cedula']} - Ciudad: ${c['ciudad']}"),
            ),
          );
        }),
      ],
    );
  }
}