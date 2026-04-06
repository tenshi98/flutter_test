// CORE – Logger Utility
// Uses the `logger` package for structured console output

import 'package:logger/logger.dart';

/// Global logger instance used throughout the app
final AppLogger appLogger = AppLogger();

class AppLogger {
  final Logger _logger = Logger(
    printer: PrettyPrinter(
      methodCount: 2,
      errorMethodCount: 8,
      lineLength: 120,
      colors: true,
      printEmojis: true,
    ),
  );

  void d(String message, [Object? extra]) => _logger.d(message, error: extra);
  void i(String message, [Object? extra]) => _logger.i(message, error: extra);
  void w(String message, [Object? extra]) => _logger.w(message, error: extra);
  void e(String message, [Object? extra]) => _logger.e(message, error: extra);
}
