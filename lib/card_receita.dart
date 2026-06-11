import 'package:flutter/material.dart';
import 'receita.dart';

class CardReceita extends StatelessWidget {
  final Receita receita;
  final VoidCallback onTap;

  const CardReceita({
    super.key,
    required this.receita,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 4,
      child: ListTile(
        leading: Image.network(
          receita.imagem,
          width: 60,
          height: 60,
          fit: BoxFit.cover,
        ),
        title: Text(receita.titulo),
        subtitle: Text(receita.categoria),
        trailing: const Icon(Icons.arrow_forward_ios),
        onTap: onTap,
      ),
    );
  }
}