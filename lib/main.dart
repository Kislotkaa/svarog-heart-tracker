import 'dart:async';
import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:svarog_heart_tracker/app.dart';
import 'package:svarog_heart_tracker/locator.dart' as di;

Future<void> main() async {
  await runZonedGuarded(() async {
    WidgetsFlutterBinding.ensureInitialized();
    await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
    await di.initLocator();

    runApp(const App());
  }, (e, s) async {
    log(e.toString());
    log(s.toString());
  });
}
