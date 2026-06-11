import 'package:flutter/material.dart';
import 'api_services.dart';
import 'card_receita.dart';
import 'drawer_menu.dart';
import 'receita.dart';
import 'tela_detalhe_receita.dart';

class TelaListaReceitas extends StatefulWidget {
  const TelaListaReceitas({super.key});

  @override
  State<TelaListaReceitas> createState() => _TelaListaReceitasState();
}

class _TelaListaReceitasState extends State<TelaListaReceitas> {
  final _buscaController = TextEditingController();
  List<Receita> _receitas = [];
  bool _carregando = false;

  Future<void> buscarReceitas() async {
    setState(() {
      _carregando = true;
    });

    final receitas = await ApiServices.buscarReceitas(
      nome: _buscaController.text,
    );

    setState(() {
      _receitas = receitas;
      _carregando = false;
    });
  }

  @override
  void initState() {
    super.initState();
    buscarReceitas();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Lista de Receitas', style: TextStyle(color: Colors.white),),
        backgroundColor: const Color.fromARGB(255, 126, 163, 197),
      ),
      drawer: const DrawerMenu(),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _buscaController,
                    decoration: const InputDecoration(
                      border: OutlineInputBorder(),
                      labelText: 'Buscar receita',
                      hintText: 'Digite o nome da receita',
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color.fromARGB(255, 255, 112, 172),
                  ),
                  onPressed: buscarReceitas,
                  child: const Text(
                    'Buscar',
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Expanded(
              child: _carregando
                  ? const Center(
                      child: CircularProgressIndicator(),
                    )
                  : _receitas.isEmpty
                      ? const Center(
                          child: Text('Nenhuma receita encontrada'),
                        )
                      : ListView.builder(
                          itemCount: _receitas.length,
                          itemBuilder: (context, index) {
                            final receita = _receitas[index];

                            return CardReceita(
                              receita: receita,
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) =>
                                        TelaDetalheReceita(receita: receita),
                                  ),
                                );
                              },
                            );
                          },
                        ),
            ),
          ],
        ),
      ),
    );
  }
}