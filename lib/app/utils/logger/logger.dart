import 'dart:developer' as developer;
import 'package:flutter/foundation.dart';

final Logger logger = Logger.instance;

class Logger {
  Logger._();
  static final instance = Logger._();

  void d(Object message) => _log(message, name: 'DEBUG', level: 500);
  void i(Object message) => _log(message, name: 'INFO', level: 800);
  void w(Object message) => _log(message, name: 'WARN', level: 900);

  void e(Object message, [Object? error, StackTrace? stackTrace]) {
    _log(
      message,
      name: 'ERROR',
      level: 1000,
      error: error,
      stackTrace: stackTrace,
    );
  }

  void _log(
    Object message, {
    required String name,
    required int level,
    Object? error,
    StackTrace? stackTrace,
  }) {
    if (!kDebugMode) return;

    developer.log(
      message.toString(),
      time: DateTime.now(),
      level: level,
      name: name,
      error: error,
      stackTrace: stackTrace,
    );
  }
}
