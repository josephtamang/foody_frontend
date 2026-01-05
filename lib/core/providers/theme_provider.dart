import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import '../sensors/light_sensor_service.dart';

class ThemeProvider extends ChangeNotifier {
  ThemeProvider() {
    _initializeLightSensor();
  }

  static const Color _brandColor = Color(0xFF7B3F3F);
  static const Color _accentColor = Color(0xFFB56A5C);

  final LightSensorService _lightSensorService = LightSensorService();
  StreamSubscription<int>? _lightSubscription;

  bool _useLightSensor = true;
  bool _isDarkMode = false;
  bool _isDisposed = false;
  int _currentLux = 0;

  bool get isDarkMode => _isDarkMode;
  bool get useLightSensor => _useLightSensor;
  int get currentLux => _currentLux;
  LightSensorService get lightSensorService => _lightSensorService;

  Future<void> _initializeLightSensor() async {
    try {
      await _lightSensorService.initialize();
      if (_lightSensorService.isAvailable) {
        _useLightSensor = true;
        _listenToLightSensor();
        debugPrint('Theme provider initialized with light sensor');
      } else {
        _useLightSensor = false;
        debugPrint('Light sensor data unavailable');
      }
    } catch (e) {
      _useLightSensor = false;
      debugPrint('Error initializing light sensor: $e');
    }
  }

  void _listenToLightSensor() {
    _lightSubscription?.cancel();
    final lightStream = _lightSensorService.getLightStream();

    if (lightStream == null) {
      debugPrint('Could not get light sensor stream');
      return;
    }

    _lightSubscription = lightStream.listen((lux) {
      final previousLux = _currentLux;
      _currentLux = lux;

      var changed = previousLux != lux;
      if (_useLightSensor) {
        final sensorDark = LightSensorService.isDarkCondition(lux);
        if (sensorDark != _isDarkMode) {
          _isDarkMode = sensorDark;
          changed = true;
          debugPrint(
            'Auto theme changed: ${_isDarkMode ? "Dark" : "Light"} ($lux lux)',
          );
        }
      }

      if (changed) {
        _notifySafely();
      }
    });
  }

  void toggleLightSensorMode(bool enabled) {
    if (enabled && !_lightSensorService.isAvailable) {
      _useLightSensor = false;
      _notifySafely();
      return;
    }

    _useLightSensor = enabled;
    if (_useLightSensor) {
      _isDarkMode = LightSensorService.isDarkCondition(_currentLux);
    }
    _notifySafely();
  }

  void toggleDarkMode() {
    // Manual toggle should override auto sensor mode for predictable UX.
    _useLightSensor = false;
    _isDarkMode = !_isDarkMode;
    _notifySafely();
  }

  void setDarkMode(bool isDark) {
    _useLightSensor = false;
    if (_isDarkMode != isDark) {
      _isDarkMode = isDark;
      _notifySafely();
    }
  }

  String getLightConditionText() {
    return LightSensorService.getLightConditionStatus(_currentLux);
  }

  Map<String, dynamic> getLightData() {
    return {
      'lux': _currentLux,
      'condition': getLightConditionText(),
      'isDarkCondition': LightSensorService.isDarkCondition(_currentLux),
    };
  }

  ThemeData getThemeData() {
    return _isDarkMode ? _darkTheme : _lightTheme;
  }

  static final ThemeData _lightTheme = _buildThemeData(isDark: false);
  static final ThemeData _darkTheme = _buildThemeData(isDark: true);

  static ThemeData _buildThemeData({required bool isDark}) {
    final baseScheme = ColorScheme.fromSeed(
      seedColor: _brandColor,
      brightness: isDark ? Brightness.dark : Brightness.light,
    );

    final scaffoldColor = isDark
        ? const Color(0xFF111318)
        : const Color(0xFFFFF8F2);
    final surfaceColor = isDark ? const Color(0xFF1B1F27) : Colors.white;
    final fieldColor = isDark ? const Color(0xFF252B36) : Colors.white;
    final borderColor = isDark
        ? const Color(0xFF3A4253)
        : const Color(0xFFD9CCC2);
    final mutedTextColor = isDark
        ? const Color(0xFFB7BECB)
        : const Color(0xFF6D7480);

    final scheme = baseScheme.copyWith(
      primary: _brandColor,
      secondary: _accentColor,
      surface: surfaceColor,
      outline: borderColor,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: isDark ? Brightness.dark : Brightness.light,
      colorScheme: scheme,
      primaryColor: _brandColor,
      scaffoldBackgroundColor: scaffoldColor,
      dividerColor: borderColor,
      appBarTheme: AppBarTheme(
        backgroundColor: isDark ? const Color(0xFF171A21) : _brandColor,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      cardTheme: CardThemeData(
        color: surfaceColor,
        elevation: isDark ? 0 : 1.5,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        shadowColor: Colors.black.withAlpha(isDark ? 0 : 20),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: fieldColor,
        hintStyle: TextStyle(color: mutedTextColor),
        labelStyle: TextStyle(color: mutedTextColor),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: borderColor, width: 1.1),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: _brandColor, width: 1.5),
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: borderColor),
        ),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: fieldColor,
        selectedColor: _brandColor,
        disabledColor: fieldColor.withAlpha(153),
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        labelStyle: TextStyle(color: scheme.onSurface),
        secondaryLabelStyle: const TextStyle(color: Colors.white),
        checkmarkColor: Colors.white,
        side: BorderSide(color: borderColor),
        shape: const StadiumBorder(),
      ),
      checkboxTheme: CheckboxThemeData(
        fillColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return _brandColor;
          }
          return isDark ? fieldColor : Colors.white;
        }),
      ),
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return _brandColor;
          }
          return isDark ? const Color(0xFF8D96A8) : const Color(0xFF9EA4AF);
        }),
        trackColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return _brandColor.withAlpha(128);
          }
          return isDark ? const Color(0xFF3A4253) : const Color(0xFFD0D5DD);
        }),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: surfaceColor,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: isDark
            ? const Color(0xFF2B313E)
            : const Color(0xFF2F3642),
        contentTextStyle: const TextStyle(color: Colors.white),
      ),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: surfaceColor,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
        ),
      ),
    );
  }

  void _notifySafely() {
    if (!_isDisposed) {
      notifyListeners();
    }
  }

  @override
  void dispose() {
    _isDisposed = true;
    _lightSubscription?.cancel();
    _lightSensorService.dispose();
    super.dispose();
  }
}
