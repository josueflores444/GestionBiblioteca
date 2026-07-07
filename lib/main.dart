import 'package:flutter/material.dart';
import 'menu_principal.dart';

void main() {
  runApp(const MiBibliotecaApp());
}

class MiBibliotecaApp extends StatelessWidget {
  const MiBibliotecaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Sistema de Biblioteca',
      theme: ThemeData(primarySwatch: Colors.indigo, useMaterial3: true),
      home: const MenuPrincipal(),
      debugShowCheckedModeBanner: false,
    );
  }
}
