class Receita {
  final String id;
  final String titulo;
  final String categoria;
  final String imagem;
  final String instrucoes;
  final String area;

  Receita({
    required this.id,
    required this.titulo,
    required this.categoria,
    required this.imagem,
    required this.instrucoes,
    required this.area,
  });

  factory Receita.fromJson(Map<String, dynamic> json) {
    return Receita(
      id: json['idMeal'] ?? '',
      titulo: json['strMeal'] ?? '',
      categoria: json['strCategory'] ?? '',
      imagem: json['strMealThumb'] ?? '',
      instrucoes: json['strInstructions'] ?? '',
      area: json['strArea'] ?? '',
    );
  }
}