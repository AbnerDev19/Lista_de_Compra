import 'package:compras/app.dart';
import 'package:compras/apresentacao/providers.dart';
import 'package:compras/dominio/item.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import '../apoio/repositorio_em_memoria.dart';

void main() {
  testWidgets('lista os itens salvos e adiciona um item novo', (tester) async {
    final data = DateTime(2026, 1, 1);
    final repositorio = RepositorioEmMemoria([
      Item(
        id: 1,
        nome: 'Arroz',
        categoria: 'Mercearia',
        criadoEm: data,
        atualizadoEm: data,
      ),
    ]);

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          itemRepositoryProvider.overrideWithValue(repositorio),
          conectividadeProvider.overrideWith((ref) => Stream.value(true)),
        ],
        child: const AppCompras(),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Arroz'), findsOneWidget);

    await tester.tap(find.text('Novo item'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Adicionar à lista'));
    await tester.pump();
    expect(find.text('Informe o nome do item.'), findsOneWidget);

    await tester.enterText(find.byType(TextFormField).first, 'Café');
    await tester.tap(find.text('Adicionar à lista'));
    await tester.pumpAndSettle();
    expect(find.text('Café'), findsOneWidget);
    expect(find.text('Arroz'), findsOneWidget);
  });
}
