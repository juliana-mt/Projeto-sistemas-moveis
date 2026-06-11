import 'dart:convert';
import 'package:http/http.dart' as http;
import 'receita.dart';

class ApiServices {
  static Future<List<Receita>> buscarReceitas({String nome = ''}) async {
    String endpoint = 'https://www.themealdb.com/api/json/v1/1/search.php?s=$nome';
    final resposta = await http.get(Uri.parse(endpoint));
    if (resposta.statusCode == 200) {
      final dados = jsonDecode(resposta.body);
      if (dados['meals'] == null) {
        return [];
      }

      return (dados['meals'] as List)
          .map((item) => Receita.fromJson(item))
          .toList();
    } else {
      return [];
    }
  }
}
