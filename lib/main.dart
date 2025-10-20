import 'package:flutter/material.dart';
import 'package:fabconta/core/app/timer_app.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';

/// The above function initializes and runs a TimerApp in Dart.
void main() async {
  WidgetsBinding widgetsBinding = WidgetsFlutterBinding.ensureInitialized();
  FlutterNativeSplash.preserve(widgetsBinding: widgetsBinding);
  runApp(const TimerApp());
}