import 'dart:convert';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class CalculatorHistoryEntry {
  const CalculatorHistoryEntry({
    required this.expression,
    required this.result,
    required this.createdAt,
  });

  final String expression;
  final String result;
  final DateTime createdAt;

  Map<String, Object> toJson() => {
        'expression': expression,
        'result': result,
        'createdAt': createdAt.toIso8601String(),
      };

  static CalculatorHistoryEntry? fromJson(Object? value) {
    if (value is! Map) return null;
    final expression = value['expression'];
    final result = value['result'];
    final createdAt = DateTime.tryParse(value['createdAt']?.toString() ?? '');
    if (expression is! String || result is! String || createdAt == null) {
      return null;
    }
    return CalculatorHistoryEntry(
      expression: expression,
      result: result,
      createdAt: createdAt,
    );
  }
}

/// Persists only completed arithmetic expressions.
///
/// Plain digit sequences are deliberately never accepted by this API, so the
/// wallet PIN, setup sequence and heir sequence cannot enter calculator
/// history.
class CalculatorHistoryService {
  CalculatorHistoryService({FlutterSecureStorage? storage})
      : _storage = storage ?? const FlutterSecureStorage();

  static const _historyKey = 'calculator_history_v1';
  static const maxEntries = 50;

  final FlutterSecureStorage _storage;

  Future<List<CalculatorHistoryEntry>> load() async {
    final raw = await _storage.read(key: _historyKey);
    if (raw == null || raw.isEmpty) return [];
    try {
      final decoded = jsonDecode(raw);
      if (decoded is! List) return [];
      return decoded
          .map(CalculatorHistoryEntry.fromJson)
          .whereType<CalculatorHistoryEntry>()
          .toList();
    } on FormatException {
      return [];
    }
  }

  Future<List<CalculatorHistoryEntry>> add({
    required String expression,
    required String result,
  }) async {
    if (!_isArithmeticExpression(expression)) {
      throw ArgumentError.value(expression, 'expression');
    }
    final entries = await load();
    entries.insert(
      0,
      CalculatorHistoryEntry(
        expression: expression,
        result: result,
        createdAt: DateTime.now(),
      ),
    );
    if (entries.length > maxEntries) {
      entries.removeRange(maxEntries, entries.length);
    }
    await _storage.write(
      key: _historyKey,
      value: jsonEncode(entries.map((entry) => entry.toJson()).toList()),
    );
    return entries;
  }

  Future<void> clear() => _storage.delete(key: _historyKey);

  bool _isArithmeticExpression(String value) =>
      RegExp(r'^\s*-?\d+(?:\.\d+)?\s+[+\-×÷]\s+-?\d+(?:\.\d+)?\s*$')
          .hasMatch(value);
}
