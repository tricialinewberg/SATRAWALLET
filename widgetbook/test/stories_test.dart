import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:satra_widgetbook/stories.dart';
import 'package:satra_widgetbook/source/widgets/calculator_button.dart';
import 'package:satra_widgetbook/source/widgets/glass_widgets.dart';

void main() {
  test('Catalog contains ten component families', () {
    expect(catalog(), hasLength(10));
  });
  testWidgets('Original calculator widget renders and responds', (tester) async {
    await tester.pumpWidget(MaterialApp(home: calculatorKey('7')));
    expect(find.byType(CalculatorButton), findsOneWidget);
    expect(find.text('7'), findsOneWidget);
    await tester.tap(find.byType(CalculatorButton));
    await tester.pump();
    expect(tester.takeException(), isNull);
  });
  testWidgets('Original inheritance card renders', (tester) async {
    await tester.pumpWidget(MaterialApp(home: sampleCard()));
    expect(find.byType(GlassCard), findsOneWidget);
    expect(find.text('Conteúdo fictício da demonstração'), findsOneWidget);
  });
  testWidgets('Original field supports editing', (tester) async {
    await tester.pumpWidget(MaterialApp(home: sampleField()));
    await tester.enterText(find.byType(TextField), 'Exemplo');
    expect(find.text('Exemplo'), findsWidgets);
    expect(tester.takeException(), isNull);
  });
  testWidgets('Semantic status is visible', (tester) async {
    await tester.pumpWidget(MaterialApp(home: sampleStatus('Concluído', Colors.green)));
    expect(find.byType(GlassStatusPill), findsOneWidget);
    expect(find.text('Concluído'), findsOneWidget);
  });
}
