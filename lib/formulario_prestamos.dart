import 'package:flutter/material.dart';

class FormularioPrestamos extends StatefulWidget {
  const FormularioPrestamos({super.key});

  @override
  State<FormularioPrestamos> createState() => _FormularioPrestamosState();
}

class _FormularioPrestamosState extends State<FormularioPrestamos> {
  final _codigoPrestamoController = TextEditingController();
  final _codigoLibroController = TextEditingController();
  final _nombreUsuarioController = TextEditingController();
  final _fechaPrestamoController = TextEditingController();

  @override
  void dispose() {
    _codigoPrestamoController.dispose();
    _codigoLibroController.dispose();
    _nombreUsuarioController.dispose();
    _fechaPrestamoController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Registro de Préstamos'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextField(
                controller: _codigoPrestamoController,
                decoration: const InputDecoration(
                  labelText: 'Código del préstamo',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 15),
              TextField(
                controller: _codigoLibroController,
                decoration: const InputDecoration(
                  labelText: 'Código del libro',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 15),
              TextField(
                controller: _nombreUsuarioController,
                decoration: const InputDecoration(
                  labelText: 'Nombre del usuario',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 15),
              TextField(
                controller: _fechaPrestamoController,
                decoration: const InputDecoration(
                  labelText: 'Fecha del préstamo (DD/MM/AAAA)',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 30),

              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.indigo,
                  foregroundColor: Colors.white,
                ),
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Préstamo guardado exitosamente'),
                    ),
                  );
                },
                child: const Text('Guardar Préstamo'),
              ),
              const SizedBox(height: 10),

              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Regresar al Menú'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
