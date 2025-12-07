import 'dart:async';

import 'package:demo/app.dart';
import 'package:demo/core/di/service_locator.dart';
import 'package:flutter/material.dart';

Future<void> main() async {
  runZonedGuarded(() async {
    WidgetsFlutterBinding.ensureInitialized();
    const flavor = String.fromEnvironment('FLAVOR', defaultValue: 'dev');
    await configureDependencies();
    runApp(const App(flavor: flavor));
  }, (e, s) => debugPrint('Uncaught: $e\n$s'));
}
