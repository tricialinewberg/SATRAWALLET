import 'package:flutter/material.dart';
import 'package:widgetbook/widgetbook.dart';
import 'source/theme/colors.dart';
import 'source/widgets/calculator_button.dart';
import 'source/widgets/glass_widgets.dart';
import 'source/widgets/nfc_password_prompt.dart';

ThemeData satraPreviewTheme() => ThemeData(
  useMaterial3: true,
  colorScheme: ColorScheme.fromSeed(seedColor: SatraColors.navy),
  scaffoldBackgroundColor: SatraColors.background,
);

Widget preview(Widget child, {bool dark = false}) => Scaffold(
  backgroundColor: dark ? Colors.black : SatraColors.background,
  body: Center(
    child: SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 350),
        child: child,
      ),
    ),
  ),
);

Widget calculatorKey(String label, {Color? background, Color? foreground,
    IconData? icon}) => preview(
  SizedBox.square(dimension: 78, child: CalculatorButton(
    label: label, icon: icon, onPressed: () {},
    backgroundColor: background ?? SatraColors.calculatorBg,
    foregroundColor: foreground ?? Colors.white,
  )), dark: true,
);

Widget sampleCard() => preview(const GlassCard(
  child: Text('Conteúdo fictício da demonstração'),
));

Widget sampleSection() => preview(const GlassSection(
  title: 'Configuração', icon: Icons.settings,
  child: Text('Exemplo sem dados pessoais'),
));

Widget sampleField() => preview(TextField(
  decoration: glassInputDecoration(labelText: 'Nome', hintText: 'Exemplo'),
));

Widget sampleStatus(String label, Color accent) => preview(
  GlassStatusPill(label: label, accent: accent),
);

List<WidgetbookNode> catalog() => [
  WidgetbookComponent(name: 'CalculatorButton', useCases: [
    WidgetbookUseCase(name: 'Digit', builder: (_) => calculatorKey('7')),
    WidgetbookUseCase(name: 'Operator', builder: (_) => calculatorKey('+')),
    WidgetbookUseCase(name: 'Equals / source', builder: (_) =>
      calculatorKey('=', background: Colors.orangeAccent)),
    WidgetbookUseCase(name: 'Equals / contrast proposal', builder: (_) =>
      calculatorKey('=', background: Colors.orangeAccent, foreground: Colors.black)),
    WidgetbookUseCase(name: 'Backspace', builder: (_) =>
      calculatorKey('Apagar', icon: Icons.backspace_outlined)),
  ]),
  WidgetbookComponent(name: 'GlassCard', useCases: [
    WidgetbookUseCase(name: 'Default', builder: (_) => sampleCard()),
    WidgetbookUseCase(name: 'Interactive', builder: (_) => preview(GlassCard(
      onTap: () {}, child: const Text('Abrir exemplo'),
    ))),
  ]),
  WidgetbookComponent(name: 'GlassSection', useCases: [
    WidgetbookUseCase(name: 'Default', builder: (_) => sampleSection()),
  ]),
  WidgetbookComponent(name: 'GlassIconChip', useCases: [
    WidgetbookUseCase(name: 'Default', builder: (_) =>
      preview(const GlassIconChip(icon: Icons.settings))),
  ]),
  WidgetbookComponent(name: 'GlassHeader', useCases: [
    WidgetbookUseCase(name: 'Default', builder: (_) =>
      preview(GlassHeader(title: 'Herança', onBack: () {}))),
  ]),
  WidgetbookComponent(name: 'GlassStatusPill', useCases: [
    WidgetbookUseCase(name: 'Success', builder: (_) =>
      sampleStatus('Concluído', SatraColors.successDark)),
    WidgetbookUseCase(name: 'Pending', builder: (_) =>
      sampleStatus('Pendente', SatraColors.warningDark)),
    WidgetbookUseCase(name: 'Error', builder: (_) =>
      sampleStatus('Falha', SatraColors.errorDark)),
  ]),
  WidgetbookComponent(name: 'glassInputDecoration', useCases: [
    WidgetbookUseCase(name: 'Editable field', builder: (_) => sampleField()),
    WidgetbookUseCase(name: 'Password masked', builder: (_) => preview(TextField(
      obscureText: true, decoration: glassInputDecoration(labelText: 'Senha fictícia'),
    ))),
  ]),
  WidgetbookComponent(name: 'glassPrimaryButton', useCases: [
    WidgetbookUseCase(name: 'Enabled', builder: (_) => preview(glassPrimaryButton(
      onPressed: () {}, child: const Text('Continuar'),
    ))),
    WidgetbookUseCase(name: 'Disabled', builder: (_) => preview(glassPrimaryButton(
      onPressed: null, child: const Text('Continuar'),
    ))),
  ]),
  WidgetbookComponent(name: 'glassSecondaryButton', useCases: [
    WidgetbookUseCase(name: 'Default', builder: (_) => preview(glassSecondaryButton(
      onPressed: () {}, child: const Text('Cancelar'),
    ))),
  ]),
  WidgetbookComponent(name: 'NFC password prompt', useCases: [
    WidgetbookUseCase(name: 'Dialog / no NFC operation', builder: (_) => preview(
      Builder(builder: (context) => FilledButton(
        onPressed: () async {
          // Discard the result; never connect to NFC or persist input.
          await promptForNfcKeyPassword(context, title: 'Senha fictícia');
        },
        child: const Text('Abrir diálogo de demonstração'),
      )),
    )),
  ]),
];
