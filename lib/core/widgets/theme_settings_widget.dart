import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/theme_provider.dart';

class ThemeSettingsWidget extends StatelessWidget {
  final bool showLightSensorStatus;
  
  const ThemeSettingsWidget({
    Key? key,
    this.showLightSensorStatus = true,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeProvider>(
      builder: (context, themeProvider, _) {
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Dark Mode Toggle
            ListTile(
              leading: Icon(
                themeProvider.isDarkMode ? Icons.dark_mode : Icons.light_mode,
              ),
              title: const Text('Dark Mode'),
              trailing: Switch(
                value: themeProvider.isDarkMode,
                onChanged: (_) {
                  themeProvider.toggleDarkMode();
                },
              ),
            ),
            const Divider(),
            
            // Light Sensor Control
            ListTile(
              enabled: themeProvider.lightSensorService.isAvailable,
              leading: const Icon(Icons.lightbulb_outline),
              title: const Text('Auto Theme (Light Sensor)'),
              subtitle: !themeProvider.lightSensorService.isAvailable
                  ? const Text('Light sensor not available on this device')
                  : null,
              trailing: Switch(
                value: themeProvider.useLightSensor && themeProvider.lightSensorService.isAvailable,
                onChanged: themeProvider.lightSensorService.isAvailable
                    ? (value) {
                        themeProvider.toggleLightSensorMode(value);
                      }
                    : null,
              ),
            ),
            
            // Light Sensor Status (if available)
            if (showLightSensorStatus && themeProvider.useLightSensor && themeProvider.lightSensorService.isAvailable)
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Container(
                  padding: const EdgeInsets.all(12.0),
                  decoration: BoxDecoration(
                    color: Theme.of(context).primaryColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Column(
                    children: [
                      Text(
                        'Light Level: ${themeProvider.currentLux} lux',
                        style: Theme.of(context).textTheme.headlineSmall,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Condition: ${themeProvider.getLightConditionText()}',
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ],
                  ),
                ),
              ),
          ],
        );
      },
    );
  }
}
