package com.example.foody

import android.content.Context
import android.hardware.Sensor
import android.hardware.SensorEvent
import android.hardware.SensorEventListener
import android.hardware.SensorManager
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel
import kotlin.math.abs

class MainActivity : FlutterActivity(), SensorEventListener {
    private val channelName = "com.example.foody/light"
    private lateinit var lightChannel: MethodChannel

    private var sensorManager: SensorManager? = null
    private var lightSensor: Sensor? = null
    private var shouldListen = false
    private var isRegistered = false
    private var lastReportedLux = -1f
    private var lastEmitAtMs = 0L
    private val minEmitIntervalMs = 350L
    private val minLuxDelta = 2f

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)

        sensorManager = getSystemService(Context.SENSOR_SERVICE) as SensorManager
        lightSensor = sensorManager?.getDefaultSensor(Sensor.TYPE_LIGHT)

        lightChannel = MethodChannel(flutterEngine.dartExecutor.binaryMessenger, channelName)
        lightChannel.setMethodCallHandler { call, result ->
            when (call.method) {
                "checkLightSensor" -> {
                    result.success(lightSensor != null)
                }
                "startListening" -> {
                    shouldListen = true
                    registerIfNeeded()
                    result.success(true)
                }
                "stopListening" -> {
                    shouldListen = false
                    unregisterIfNeeded()
                    result.success(true)
                }
                else -> result.notImplemented()
            }
        }
    }

    private fun registerIfNeeded() {
        if (isRegistered || !shouldListen || lightSensor == null) {
            return
        }
        val registered = sensorManager?.registerListener(
            this,
            lightSensor,
            SensorManager.SENSOR_DELAY_UI
        ) ?: false
        isRegistered = registered
    }

    private fun unregisterIfNeeded() {
        if (!isRegistered) {
            return
        }
        sensorManager?.unregisterListener(this, lightSensor)
        isRegistered = false
    }

    override fun onSensorChanged(event: SensorEvent?) {
        if (event?.sensor?.type != Sensor.TYPE_LIGHT) {
            return
        }

        val lux = event.values.firstOrNull() ?: return
        val now = System.currentTimeMillis()
        val delta = if (lastReportedLux < 0f) Float.MAX_VALUE else abs(lux - lastReportedLux)

        if (delta < minLuxDelta && (now - lastEmitAtMs) < minEmitIntervalMs) {
            return
        }

        lastReportedLux = lux
        lastEmitAtMs = now
        lightChannel.invokeMethod("onLightData", lux.toInt().coerceAtLeast(0))
    }

    override fun onAccuracyChanged(sensor: Sensor?, accuracy: Int) {
        // No-op.
    }

    override fun onResume() {
        super.onResume()
        registerIfNeeded()
    }

    override fun onPause() {
        unregisterIfNeeded()
        super.onPause()
    }

    override fun onDestroy() {
        unregisterIfNeeded()
        lightChannel.setMethodCallHandler(null)
        super.onDestroy()
    }
}
