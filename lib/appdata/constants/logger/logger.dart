import 'package:flutter/foundation.dart';

enum LogLevel { info, warning, success, error, fatal, exception }

class CustomLogger {
  void log({
    required LogLevel level,
    required String message,
    int stackTraceLevel = 2,
  }) {
    final logConfig = switch (level) {
      LogLevel.info => (emoji: 'ℹ️', label: 'INFO'),
      LogLevel.warning => (emoji: '⚠️', label: 'WARNING'),
      LogLevel.success => (emoji: '✅', label: 'SUCCESS'),
      LogLevel.error => (emoji: '❌', label: 'ERROR'),
      LogLevel.fatal => (emoji: '💥', label: 'FATAL'),
      LogLevel.exception => (emoji: '🛑', label: 'EXCEPTION'),
    };

    final stackTrace = StackTrace.current;
    final stackLines = stackTrace.toString().split('\n');

    final relevantStackLines = stackLines
        .asMap()
        .entries
        .where((entry) => entry.key > 0 && entry.key <= stackTraceLevel)
        .map((entry) => '│ #${entry.key - 1}   ${entry.value}')
        .toList();

    final divider = '┌${'─' * 111}';
    final middleDivider = '├${'┄' * 111}';
    final endDivider = '└${'─' * 111}';

    final logOutput = [
      divider,
      ...relevantStackLines,
      middleDivider,
      '│ ${logConfig.emoji} [${logConfig.label}] $message',
      endDivider,
    ].join('\n');

    debugPrint(logOutput);
  }

  void info(String message, {int stackTraceLevel = 2}) {
    log(
      level: LogLevel.info,
      message: message,
      stackTraceLevel: stackTraceLevel,
    );
  }

  void warning(String message, {int stackTraceLevel = 2}) {
    log(
      level: LogLevel.warning,
      message: message,
      stackTraceLevel: stackTraceLevel,
    );
  }

  void success(String message, {int stackTraceLevel = 2}) {
    log(
      level: LogLevel.success,
      message: message,
      stackTraceLevel: stackTraceLevel,
    );
  }

  void error(String message, {int stackTraceLevel = 2}) {
    log(
      level: LogLevel.error,
      message: message,
      stackTraceLevel: stackTraceLevel,
    );
  }

  void fatal(String message, {int stackTraceLevel = 2}) {
    log(
      level: LogLevel.fatal,
      message: message,
      stackTraceLevel: stackTraceLevel,
    );
  }

  void exception(String message, {int stackTraceLevel = 2}) {
    log(
      level: LogLevel.exception,
      message: message,
      stackTraceLevel: stackTraceLevel,
    );
  }
}
