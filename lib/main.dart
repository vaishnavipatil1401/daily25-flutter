import 'package:flutter/material.dart';

import 'app/app.dart';
import 'dependency_injection/injection.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const DependencyInjection(child: Daily25App()));
}
