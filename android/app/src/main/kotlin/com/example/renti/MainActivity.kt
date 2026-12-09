package com.example.renti

import android.Manifest
import android.app.Notification
import android.app.NotificationChannel
import android.app.NotificationManager
import android.app.PendingIntent
import android.content.Context
import android.content.Intent
import android.content.pm.PackageManager
import android.os.Build
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity() {

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, "renti/avisos")
            .setMethodCallHandler { call, result ->
                when (call.method) {
                    "pedirPermiso" -> {
                        pedirPermiso()
                        result.success(null)
                    }
                    "mostrar" -> {
                        mostrar(
                            call.argument<Int>("id") ?: 0,
                            call.argument<String>("titulo") ?: "Renti",
                            call.argument<String>("mensaje") ?: ""
                        )
                        result.success(null)
                    }
                    else -> result.notImplemented()
                }
            }
    }

    // Android 13 o superior exige que la persona acepte los avisos.
    private fun pedirPermiso() {
        if (Build.VERSION.SDK_INT >= 33 &&
            checkSelfPermission(Manifest.permission.POST_NOTIFICATIONS) !=
            PackageManager.PERMISSION_GRANTED
        ) {
            requestPermissions(arrayOf(Manifest.permission.POST_NOTIFICATIONS), 1001)
        }
    }

    @Suppress("DEPRECATION")
    private fun mostrar(id: Int, titulo: String, mensaje: String) {
        val gestor = getSystemService(Context.NOTIFICATION_SERVICE) as NotificationManager
        val constructor = if (Build.VERSION.SDK_INT >= 26) {
            gestor.createNotificationChannel(
                NotificationChannel("avisos", "Avisos de Renti", NotificationManager.IMPORTANCE_HIGH)
            )
            Notification.Builder(this, "avisos")
        } else {
            Notification.Builder(this).setPriority(Notification.PRIORITY_HIGH)
        }

        val abrir = PendingIntent.getActivity(
            this,
            0,
            Intent(this, MainActivity::class.java).addFlags(Intent.FLAG_ACTIVITY_SINGLE_TOP),
            PendingIntent.FLAG_IMMUTABLE or PendingIntent.FLAG_UPDATE_CURRENT
        )

        gestor.notify(
            id,
            constructor
                .setSmallIcon(R.drawable.ic_stat_renti)
                .setContentTitle(titulo)
                .setContentText(mensaje)
                .setStyle(Notification.BigTextStyle().bigText(mensaje))
                .setContentIntent(abrir)
                .setAutoCancel(true)
                .build()
        )
    }
}
