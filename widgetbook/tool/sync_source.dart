import 'dart:io';

void main() {
  final root = Directory.current;
  final parent = root.parent;
  final paths = [
    'theme/colors.dart',
    'widgets/calculator_button.dart',
    'widgets/glass_widgets.dart',
    'widgets/nfc_password_prompt.dart',
  ];
  for (final path in paths) {
    final input = File('${parent.path}/lib/$path');
    if (!input.existsSync()) {
      throw StateError('Missing source: $path. Run from widgetbook/.');
    }
    final output = File('${root.path}/lib/source/$path');
    output.parent.createSync(recursive: true);
    output.writeAsBytesSync(input.readAsBytesSync());
  }
  stdout.writeln('Synced four original Flutter files.');
}
