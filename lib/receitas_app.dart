import 'package:flutter/material.dart';
import 'tela_inicial.dart';

class Receitas extends StatelessWidget {
  const Receitas();

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Receitas",
      home: const TelaInicial(),
    );
  }
}