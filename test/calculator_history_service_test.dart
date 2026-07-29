import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:calculadora/services/calculator_history_service.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  CalculatorHistoryService newService() {
    FlutterSecureStorage.setMockInitialValues({});
    return CalculatorHistoryService(storage: const FlutterSecureStorage());
  }

  test('persists completed calculations newest first', () async {
    final service = newService();

    await service.add(expression: '7 + 3', result: '10');
    await service.add(expression: '10 × 2', result: '20');

    final entries = await service.load();
    expect(entries, hasLength(2));
    expect(entries.first.expression, '10 × 2');
    expect(entries.first.result, '20');
    expect(entries.last.expression, '7 + 3');
  });

  test('refuses plain digit sequences used by access codes', () async {
    final service = newService();

    for (final secret in ['21', '1234', '589301']) {
      expect(
        () => service.add(expression: secret, result: secret),
        throwsArgumentError,
      );
    }

    expect(await service.load(), isEmpty);
  });

  test('clears persisted history', () async {
    final service = newService();
    await service.add(expression: '8 ÷ 2', result: '4');

    await service.clear();

    expect(await service.load(), isEmpty);
  });

  test('keeps only the latest fifty calculations', () async {
    final service = newService();

    for (var i = 0; i < 55; i++) {
      await service.add(expression: '$i + 1', result: '${i + 1}');
    }

    final entries = await service.load();
    expect(entries, hasLength(CalculatorHistoryService.maxEntries));
    expect(entries.first.expression, '54 + 1');
    expect(entries.last.expression, '5 + 1');
  });
}
