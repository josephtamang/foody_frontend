# Light Sensor Integration

This document explains how the light sensor functionality works in the Foody app and how to use it.

## Overview

The app now includes automatic dark mode switching based on ambient light using the device's light sensor. The light sensor detects the ambient light intensity (measured in lux) and automatically adjusts the app's theme accordingly.

## Features

- **Automatic Dark Mode**: The app automatically switches to dark mode when it detects low light conditions
- **Manual Control**: Users can manually toggle between light and dark modes
- **Light Sensor Toggle**: Users can enable/disable automatic theme switching based on light sensor readings
- **Light Level Display**: Shows current ambient light level in lux and condition status

## How It Works

### Light Intensity Thresholds

The app uses the following thresholds to detect light conditions:

- **Dark** (< 50 lux): Very low light conditions (night/dark room) → Dark Mode
- **Dim** (50-200 lux): Low light conditions (dusk/dim room)
- **Normal** (200-500 lux): Normal indoor lighting
- **Bright** (> 500 lux): Bright light conditions (daylight/bright room)

Dark mode activates automatically when light levels fall below 50 lux.

## Files Added

### 1. `lib/core/sensors/light_sensor_service.dart`
Service class that manages light sensor stream and provides utility methods for light analysis.

**Key Methods:**
- `initialize()`: Initializes the light sensor stream
- `getLightStream()`: Returns stream of light intensity values
- `isDarkCondition(int lux)`: Checks if light level indicates dark conditions
- `getLightConditionStatus(int lux)`: Returns text description of light conditions

### 2. `lib/core/providers/theme_provider.dart`
Provider class that manages theme state and responds to light sensor changes.

**Key Properties:**
- `isDarkMode`: Current theme mode
- `useLightSensor`: Whether automatic light sensor switching is enabled
- `currentLux`: Current light intensity reading

**Key Methods:**
- `toggleDarkMode()`: Manually toggle between light/dark mode
- `toggleLightSensorMode(bool)`: Enable/disable light sensor automatic switching
- `getThemeData()`: Returns current theme configuration
- `getLightData()`: Returns current light sensor data for display

### 3. `lib/core/widgets/theme_settings_widget.dart`
UI widget for displaying theme settings and light sensor status.

**Features:**
- Dark mode toggle switch
- Light sensor automatic mode toggle
- Current light level and condition display

## Usage in UI

### Adding Theme Settings to a Screen

```dart
import 'package:foody/core/widgets/theme_settings_widget.dart';

class SettingsPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ListView(
        children: const [
          ThemeSettingsWidget(showLightSensorStatus: true),
          // Other settings...
        ],
      ),
    );
  }
}
```

### Accessing Theme State in Code

```dart
import 'package:provider/provider.dart';
import 'package:foody/core/providers/theme_provider.dart';

// Get current theme state
final isDark = context.read<ThemeProvider>().isDarkMode;

// Listen to theme changes
context.watch<ThemeProvider>().isDarkMode; // Rebuilds when theme changes

// Manually set theme
context.read<ThemeProvider>().setDarkMode(true);

// Get light sensor data
final lightData = context.read<ThemeProvider>().getLightData();
print('Current light level: ${lightData['lux']} lux');
print('Light condition: ${lightData['condition']}');
```

### Conditional Styling Based on Theme

```dart
Widget build(BuildContext context) {
  final isDark = context.watch<ThemeProvider>().isDarkMode;
  
  return Container(
    color: isDark ? Colors.grey[900] : Colors.white,
    child: Text(
      'Hello',
      style: TextStyle(
        color: isDark ? Colors.white : Colors.black,
      ),
    ),
  );
}
```

## Configuration

### Adjust Light Threshold

To change when dark mode activates, modify the `isDarkCondition()` method in `light_sensor_service.dart`:

```dart
static bool isDarkCondition(int lux) {
  return lux < 50;  // Change this threshold (e.g., 100 for more sensitive)
}
```

### Customize Themes

Edit the `_lightTheme` and `_darkTheme` properties in `theme_provider.dart` to change colors, fonts, and styling.

## Permissions

### Android

The light sensor uses the SENSOR permission which is granted by default. No additional configuration is needed.

### iOS

Light sensor support on iOS devices is limited. The feature will gracefully fall back to manual theme control if the sensor is unavailable.

## Troubleshooting

### Light Sensor Not Working

1. Ensure device has a light sensor (most modern phones do)
2. Check that the app has permissions to access sensors
3. On iOS, verify the app is running on an actual device (simulator may not support all sensors)
4. Check device manufacturer's sensor documentation

### Theme Not Changing

1. Verify light sensor is enabled in settings
2. Check if light levels are actually low enough (< 50 lux) to trigger dark mode
3. Manually toggle dark mode to confirm theme switching works
4. Check device light sensor position isn't blocked

### Automatic Switching Too Sensitive

Increase the lux threshold in `isDarkCondition()` from 50 to a higher value (e.g., 100 or 150):

```dart
static bool isDarkCondition(int lux) {
  return lux < 150;  // Higher threshold = more sensitive
}
```

## Future Enhancements

- Add user-configurable light threshold settings
- Add theme transition animations
- Add more theme variants beyond light/dark
- Add custom color scheme support per theme
- Add theme scheduling (time-based automatic switching)
