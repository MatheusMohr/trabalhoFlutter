import 'package:flutter/material.dart';
import 'package:trabalhoflutter/screens/calculadora.dart';
import 'package:trabalhoflutter/screens/homepage.dart';
import 'package:trabalhoflutter/screens/sobre.dart';
import 'package:trabalhoflutter/screens/login.dart'; // importa a tela de login

class MenuComponent extends StatelessWidget {
  const MenuComponent({super.key});

  @override
  Widget build(BuildContext context) {
    final Color menuBlue = Colors.blueGrey;

    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          UserAccountsDrawerHeader(
            accountName: const Text(
              "Admin",
              style: TextStyle(color: Colors.white),
            ),
            accountEmail: const Text(
              "admin@email.com",
              style: TextStyle(color: Colors.white70),
            ),
            decoration: BoxDecoration(
              color: menuBlue,
            ),
          ),
          ListTile(
            leading: Icon(Icons.home_outlined, color: menuBlue),
            title: const Text(
              "Tela Inicial",
              style: TextStyle(color: Colors.black87),
            ),
            onTap: () {
              Navigator.pop(context);
              Navigator.pushReplacement(
                  context, MaterialPageRoute(builder: (_) => const HomePage()));
            },
          ),
          ListTile(
            leading: Icon(Icons.calculate_outlined, color: menuBlue),
            title: const Text(
              "Calculadora",
              style: TextStyle(color: Colors.black87),
            ),
            onTap: () {
              Navigator.pop(context);
              Navigator.pushReplacement(
                  context, MaterialPageRoute(builder: (_) => const CalculadoraPage()));
            },
          ),
          const Divider(color: Colors.grey),
          ListTile(
            leading: Icon(Icons.info_outline, color: menuBlue),
            title: const Text(
              "Sobre",
              style: TextStyle(color: Colors.black87),
            ),
            onTap: () {
              Navigator.pop(context);
              Navigator.pushReplacement(
                  context, MaterialPageRoute(builder: (_) => const SobrePage()));
            },
          ),
          const Divider(color: Colors.grey),
          ListTile(
            leading: Icon(Icons.logout, color: menuBlue),
            title: const Text(
              "Sair",
              style: TextStyle(color: Colors.black87),
            ),
            onTap: () {
              Navigator.pop(context);
              Navigator.pushReplacement(
                  context, MaterialPageRoute(builder: (_) => const LoginPage()));
            },
          ),
        ],
      ),
    );
  }
}
