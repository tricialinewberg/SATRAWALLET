# SATRA Wallet — Design System / Developer Handoff

**Status:** biblioteca de design em evolução; catálogo inicial em revisão.
**Referência de código:** 3f1135f58429be885c71adcb71242acb37dc4369.
**Figma:** https://www.figma.com/design/mlmBUPPxBlezY2NFeIKWrB/
**Handoff:** https://www.figma.com/design/mlmBUPPxBlezY2NFeIKWrB/?node-id=44-2

## Estrutura

00 Cover; 01 Getting Started; 02 Foundations; 03 Core Components;
04 Calculator; 05 Wallet & Payments; 06 Security & Recovery;
07 Inheritance & Support; 08 Mobile Screens; 09 Accessibility & QA;
10 Developer Handoff; 11 Governance & Changelog; 12 Portfolio Case Study.

Snapshot Figma: 238 masters/variantes, 61 conjuntos, 92 entradas incluindo
componentes avulsos, 72 variáveis e nove estilos de texto. Contagens não
equivalem a classes Dart. A página 08 representa 19 rotas; comparação
com capturas originais pendente.

## Arquitetura e tokens

Flutter Material 3, ColorScheme.fromSeed, SatraColors.background,
fontes de plataforma (Roboto como referência Android) e transições de
rota zero. Fonte canônica em lib/theme/colors.dart.

| Token de design | Runtime |
|---|---|
| color/navy #0B2545 | SatraColors.navy |
| color/medium #1B4F8C | SatraColors.medium |
| color/light #A9D6E5 | SatraColors.light |
| color/background #F4F8FB | SatraColors.background |
| color/calculatorBg #2C2C2C | SatraColors.calculatorBg |
| color/success #3FBF6F | SatraColors.success |
| feedback/success #27864A | SatraColors.successDark |
| feedback/error #7A1F1F | SatraColors.errorDark |
| feedback/warning #7A5200 | SatraColors.warningDark |
| action/calculator #FFAB40 | Colors.orangeAccent |
| surface/card #FFFFFF | Colors.white |
| surface/calculator #000000 | Colors.black |

Aliases de herança: glassVoid=background, glass=white, glassFrost=light,
glassBone=navy, glassBoneDim=medium, glassAqua=medium, glassAmber=warning.
Não representam efeito blur. Espaçamento, raios, tamanhos de texto e
tokens semânticos Figma mapeiam parâmetros locais (EdgeInsets, SizedBox,
BorderRadius, TextStyle); não existe módulo Dart gerado de tokens.

## Componentes e uso

| Figma | Flutter |
|---|---|
| Calculator / Key | CalculatorButton |
| Core / Button | FilledButton, OutlinedButton, TextButton |
| Core / Field | TextField, InputDecoration |
| Core / Switch | Switch, SwitchListTile |
| Core / Segmented control | SegmentedButton |
| Core / Card | Card, GlassCard (padrão relacionado) |
| Core / App bar | AppBar, GlassHeader (padrão relacionado) |
| Herança | GlassCard, GlassSection, GlassIconChip, GlassStatusPill, GlassHeader, glassInputDecoration, glassPrimaryButton, glassSecondaryButton |
| NFC / senha | promptForNfcKeyPassword |
| Wallet / Payment received banner | PaymentReceivedBanner (depende de serviço) |

Famílias específicas de carteira, PIN, recuperação e herança são
composições nos arquivos lib/screens/. Consulte a tabela de 92 entradas
no Figma para IDs, propriedades e estados.

## Qualidade e manutenção

- Reutilize instâncias vinculadas e preserve a semântica dos tokens.
- Identifique propostas de acessibilidade separadamente da reprodução.
- Contraste: branco sobre laranja falha (1,88:1); preto proposto passa
  (11,15:1). Use variantes escuras de feedback para texto.
- Alvos recomendados 48 dp; verificar semântica, foco, teclado,
  escala de texto, TalkBack/VoiceOver, PT/EN e largura em dispositivos.
- Não inclua informações pessoais, chaves, credenciais ou pagamentos
  reais em exemplos. Testes visuais não certificam segurança.
- CI existente em .github/workflows/build-apk.yml: flutter analyze,
  flutter test e build APK conforme gatilho. O catálogo tem verificação
  isolada; não modifica o app ou seu pipeline existente.

## Catálogo executável

Veja [Widgetbook](../widgetbook/README.md). A cobertura inicial importa
widgets reais sincronizados do código original. Estados dependentes de
serviços exigem mocks antes de serem incluídos. Não declarar paridade
pixel a pixel ou aprovação de runtime sem evidência de testes.
