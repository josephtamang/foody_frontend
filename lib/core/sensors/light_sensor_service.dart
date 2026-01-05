import 'dart:async';
import 'package:flutter/services.dart';

class LightSensorService {
  static const platform = MethodChannel('com.example.foody/light');
  
  late StreamController<int> _lightStreamController;
  bool _isAvailable = false; // Will be set to true once stream is running
  int _currentLux = 200; // Default value
  Timer? _simulationTimer;
  
  LightSensorService() {
    _lightStreamController = StreamController<int>.broadcast();
  }
  
  /// Initialize light sensor stream
  Future<void> initialize() async {
    try {
      // Try to access light sensor through platform channel
      final bool hasHardware = await _checkLightSensorAvailability();
      if (hasHardware) {
        _listenToLightStream();
        print('✅ Light sensor initialized successfully (hardware)');
      } else {
        print('⚠️ Light sensor hardware not available - using simulated data');
        _startSimulatedLightSensor();
      }
      // Mark as available once we have a data source
      _isAvailable = true;
    } on MissingPluginException catch (e) {
      print('❌ Light sensor plugin not available: $e - using simulated data');
      _startSimulatedLightSensor();
      _isAvailable = true;
    } on PlatformException catch (e) {
      print('❌ Platform error: $e - using simulated data');
      _startSimulatedLightSensor();
      _isAvailable = true;
    } catch (e) {
      print('❌ Error initializing light sensor: $e - using simulated data');
      _startSimulatedLightSensor();
      _isAvailable = true;
    }
  }
  
  /// Check if light sensor hardware is available
  Future<bool> _checkLightSensorAvailability() async {
    try {
      final bool result = await platform.invokeMethod('checkLightSensor');
      return result;
    } catch (e) {
      return false;
    }
  }
  
  /// Listen to light sensor stream from platform channel
  void _listenToLightStream() {
    try {
      platform.setMethodCallHandler((call) async {
        if (call.method == 'onLightData') {
          final int lux = call.arguments as int;
          _currentLux = lux;
          if (!_lightStreamController.isClosed) {
            _lightStreamController.add(lux);
          }
        }
      });
      
      // Start listening from platform
      platform.invokeMethod('startListening');
    } catch (e) {
      print('Error setting up light stream: $e');
      _startSimulatedLightSensor();
    }
  }
  
  /// Start simulated light sensor for testing/demo
  void _startSimulatedLightSensor() {
    // Simulate light sensor data with realistic values
    // Values will oscillate between 40 and 550 lux
    int direction = 1;
    int simulatedLux = 200;
    
    _simulationTimer?.cancel();
    _simulationTimer = Timer.periodic(const Duration(milliseconds: 600), (timer) {
      if (_lightStreamController.isClosed) {
        timer.cancel();
        return;
      }
      
      // Simulate light changes with random variation
      simulatedLux += (direction * (30 + ((simulatedLux % 3) * 20)));
      
      if (simulatedLux >= 550) {
        direction = -1;
      } else if (simulatedLux <= 40) {
        direction = 1;
      }
      
      _currentLux = simulatedLux.clamp(40, 550);
      _lightStreamController.add(_currentLux);
    });

    // Emit an initial value immediately so UI does not wait for the first tick.
    if (!_lightStreamController.isClosed) {
      _lightStreamController.add(_currentLux);
    }
    
    print('📊 Simulated light sensor started');
  }
  
  /// Check if light sensor data stream is available
  bool get isAvailable => _isAvailable;
  
  /// Get current lux value
  int get currentLux => _currentLux;
  
  /// Get light sensor stream
  Stream<int>? getLightStream() {
    if (_lightStreamController.isClosed) {
      return null;
    }
    return _lightStreamController.stream;
  }
  
  /// Determine if light levels indicate dark conditions
  /// Threshold: values below 50 lux are considered dark
  static bool isDarkCondition(int lux) {
    return lux < 50;
  }
  
  /// Get light condition status
  /// Returns: 'dark', 'dim', 'normal', 'bright'
  static String getLightConditionStatus(int lux) {
    if (lux < 50) {
      return 'dark';
    } else if (lux < 200) {
      return 'dim';
    } else if (lux < 500) {
      return 'normal';
    } else {
      return 'bright';
    }
  }
  
  /// Dispose light sensor resources
  void dispose() {
    _simulationTimer?.cancel();
    platform.setMethodCallHandler(null);
    platform.invokeMethod('stopListening').catchError((_) {});
    _lightStreamController.close();
  }
}
