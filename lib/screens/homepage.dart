import 'package:flutter/material.dart';
import 'package:trabalhoflutter/component/menu-component.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Página Inicial'),
        centerTitle: true,
      ),
      drawer: const MenuComponent(),
      body: const Center(
        child: Text(
          'Bem-vindo!',
          style: TextStyle(
            fontSize: 60,
            fontWeight: FontWeight.bold,
            color: Colors.black26,
            letterSpacing: 1.7,
            fontStyle: FontStyle.italic,
          ),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}
