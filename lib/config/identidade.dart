import 'package:material_ui/material_ui.dart';

class Integrante {
  const Integrante({required this.nome, required this.matricula});

  final String nome;
  final String matricula;
}

abstract final class Identidade {
  static const nomeDoApp = 'Lista de compras';

  static const descricao =
      'Lista de compras com armazenamento local em SQLite e envio posterior '
      'ao servidor.';

  static const turma = 'Desenvolvimento para Dispositivos Móveis — 2026';

  static const integrantes = <Integrante>[];

  static const corSemente = Color(0xFF42634D);

  static const categorias = ['Hortifrúti', 'Mercearia', 'Limpeza', 'Higiene'];
}
