import 'package:flutter/material.dart';

class FormularioLibros extends StatefulWidget {
  const FormularioLibros({super.key});

  @override
  State<FormularioLibros> createState() => _FormularioLibrosState();
}

class _FormularioLibrosState extends State<FormularioLibros> {
  final _codigoController = TextEditingController();
  final _tituloController = TextEditingController();
  final _autorController = TextEditingController();
  final _anioController = TextEditingController();

  @override
  void dispose() {
    _codigoController.dispose();
    _tituloController.dispose();
    _autorController.dispose();
    _anioController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Registro de Libros'),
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
                controller: _codigoController,
                decoration: const InputDecoration(
                  labelText: 'Código del libro',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 15),
              TextField(
                controller: _tituloController,
                decoration: const InputDecoration(
                  labelText: 'Título',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 15),
              TextField(
                controller: _autorController,
                decoration: const InputDecoration(
                  labelText: 'Autor',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 15),
              TextField(
                controller: _anioController,
                decoration: const InputDecoration(
                  labelText: 'Año de publicación',
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.number,
              ),
              const SizedBox(height: 30),

              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.indigo,
                  foregroundColor: Colors.white,
                ),
                onPressed: () {
                  // Aquí iría la lógica para guardar los datos
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Libro guardado exitosamente'),
                    ),
                  );
                },
                child: const Text('Guardar Libro'),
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
