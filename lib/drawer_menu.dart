import 'package:flutter/material.dart';
import 'tela_inicial.dart';
import 'tela_lista_receitas.dart';

class DrawerMenu extends StatelessWidget {
  const DrawerMenu();

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        children: [
          const DrawerHeader(
            decoration: BoxDecoration(
              color: const Color.fromARGB(255, 219, 162, 226),
            ),
            child: Center(
              child: Text(
                'Menu de Receitas',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          ListTile(
            title: const Text('Tela Inicial'),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const TelaInicial(),
                ),
              );
            },
          ),
          ListTile(
            title: const Text('Lista de Receitas'),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const TelaListaReceitas(),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}