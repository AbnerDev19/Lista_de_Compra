# Desenvolvimento app

**Nota** · 10  
**Grupo** · Até 3 integrantes

Implementar o tutorial da [Aula 15 — Flutter com SQLite, arquitetura em camadas e distribuição do APK](https://github.com/claulis/Desenvolvimento-para-Dispositivos-Moveis-2026/blob/main/aulas/aula-15-flutter-tutorial-integrador-sqlite.md).

1. Publicar o código em um [repositório](https://nead.ifb.edu.br/mod/url/view.php?id=980008) no GitHub e publicar o APK (7 pontos).
2. Criar um README com print do app funcionando e uma explicação da arquitetura utilizada (3 pontos).

Enviar o link do [repositório](https://nead.ifb.edu.br/mod/url/view.php?id=980008).

## Lista de compras

O app organiza uma lista de compras por categoria. É possível cadastrar e editar itens, marcar o que já foi comprado e excluir um item deslizando o cartão para a esquerda. As alterações são gravadas no SQLite e continuam disponíveis sem conexão.

## Print do app funcionando

<img src="docs/lista-de-compras.png" alt="Lista de compras com cinco itens e duas compras marcadas" width="420">

Captura da interface Flutter durante um teste de execução com dados de exemplo em memória.

## Arquitetura

| Camada | Responsabilidade |
| --- | --- |
| `lib/apresentacao` | Telas e componentes. O Riverpod carrega a lista e atualiza a interface após cada operação. O GoRouter gerencia a navegação. |
| `lib/dominio` | Entidade `Item`, validações, cálculo do progresso e contrato `ItemRepository`. |
| `lib/dados` | Implementação do repositório com SQLite, sincronização simulada e integração com o Android. |
| `lib/config` | Nome do aplicativo, integrantes, turma, cor e categorias. |

Ao salvar um item, a tela valida os dados pelas regras do domínio. O controlador chama o contrato do repositório e a implementação grava o item no SQLite como pendente de envio. O Riverpod atualiza a lista e a barra de progresso.

O botão de sincronização envia os itens pendentes a um serviço simulado. Em caso de falha temporária, o sincronizador faz novas tentativas com intervalo crescente. Quando o app detecta que a rede voltou, tenta sincronizar novamente. A exclusão é local, conforme a simplificação do tutorial.

O endereço `compras://app/item/1` abre o item de ID 1 quando ele está presente no banco. A tela **Sobre** usa um `MethodChannel` para consultar, em Kotlin, o modelo, a versão do Android e o nível da bateria.

## Executar e testar

Use Flutter 3.50.1, JDK 21 e o SDK do Android. Preencha os nomes e as matrículas reais do grupo em `lib/config/identidade.dart`.

```bash
flutter pub get
flutter analyze
flutter test
flutter run
```

No Linux, os testes do banco usam a biblioteca fornecida pelo pacote `libsqlite3-dev`.

## Gerar e publicar o APK

O workflow **APK Android** roda a análise, os testes e a compilação. Ele pode ser executado em **Actions → APK Android → Run workflow**. O arquivo `app-release.apk` fica no artefato **Compras-Aula15**.

Para publicar o APK em uma Release, envie uma tag de versão após publicar os arquivos do projeto:

```bash
git tag v1.0.0
git push origin v1.0.0
```

Quando a execução da tag terminar, o APK aparece em **Releases**. A assinatura é a de demonstração configurada no projeto.

Para compilar localmente, use `flutter build apk --release`. O arquivo sai em `build/app/outputs/flutter-apk/app-release.apk`.
