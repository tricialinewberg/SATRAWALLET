import 'package:flutter/material.dart';
import 'package:widgetbook/widgetbook.dart';
import 'stories.dart';

void main() => runApp(Widgetbook.material(
  directories: catalog(),
  lightTheme: satraPreviewTheme(),
));
