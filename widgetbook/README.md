# SATRA Widgetbook

Catálogo isolado de widgets Flutter reais. Não inicia o aplicativo, wallet,
serviços de rede, NFC ou biometria. Não insira dados pessoais ou credenciais.

## Executar

Na raiz do repositório, use Flutter stable:

```sh
cd widgetbook
dart tool/sync_source.dart
flutter pub get
flutter create --platforms=web --project-name=satra_widgetbook --no-pub .
flutter pub get
flutter run -d chrome -t lib/main.dart
```

O script sincroniza diretamente quatro arquivos originais de lib/ (sem
alterá-los). A cópia gerada é ignorada pelo Git. O projeto é independente
das dependências nativas da carteira. O scaffolding web é gerado localmente.

## Verificar

```sh
flutter analyze lib test tool
flutter test
flutter build web -t lib/main.dart
```

CI proposta: confira os checks do pull request. Não interpretar um build
do catálogo como teste de segurança da carteira. A versão inicial cobre
10 famílias de widgets/funções, não os 238 componentes Figma. Os demais
são composições de tela ou dependem de serviços; exigir mocks/injeção de
dependências antes de incluí-los. PaymentReceivedBanner foi excluído
porque assina o stream do serviço financeiro. O rótulo Apagar e o
foreground preto do igual são demonstrações de propostas, não alterações
do app. Não há publicação do catálogo neste PR.

[Guia de Design System](../docs/design-system.md)
