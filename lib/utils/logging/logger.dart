import 'package:logging/logging.dart';
import 'package:my_travel_kaki_app/utils/extensions/extensions.dart';

class AppLogger {
  static final AppLogger _instance = AppLogger._internal();
  final Logger _logger = Logger('AppLogger');

  factory AppLogger() {
    return _instance;
  }

  AppLogger._internal() {
    // Configure the logger
    Logger.root.level = Level.ALL; // Set the default logging level
    Logger.root.onRecord.listen((LogRecord record) {
      ('${record.level.name}: ${record.time}: ${record.message}').log('Logger');
      if (record.error != null) {
        ('Error: ${record.error}').log('Logger');
      }
      if (record.stackTrace != null) {
        ('StackTrace: ${record.stackTrace}').log('Logger');
      }
    });
  }

  static void info(String message, [Object? error, StackTrace? stackTrace]) {
    _instance._logger.info(message, error, stackTrace);
  }

  static void warning(String message, [Object? error, StackTrace? stackTrace]) {
    _instance._logger.warning(message, error, stackTrace);
  }

  static void error(String message, [Object? error, StackTrace? stackTrace]) {
    _instance._logger.severe(message, error, stackTrace);
  }

  static void debug(String message, [Object? error, StackTrace? stackTrace]) {
    _instance._logger.fine(message, error, stackTrace);
  }
}
