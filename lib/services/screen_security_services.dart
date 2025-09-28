import 'package:flutter/material.dart';
import 'package:screen_protector/screen_protector.dart';

/// Servicio para manejar la seguridad de pantalla (bloqueo de capturas)
class ScreenSecurityService {
  /// Activa la protección contra capturas de pantalla
  static Future<void> enableProtection() async {
    try {
      // Método multiplataforma (Android e iOS)
      await ScreenProtector.preventScreenshotOn();
      
      // Opcional: Prevenir grabación de pantalla (iOS)
      await ScreenProtector.protectDataLeakageOn();
      
      debugPrint('Protección de pantalla activada');
    } catch (e) {
      debugPrint('Error al activar protección de pantalla: $e');
    }
  }

  /// Desactiva la protección contra capturas de pantalla
  static Future<void> disableProtection() async {
    try {      
      // Desactivar método multiplataforma
      await ScreenProtector.preventScreenshotOff();
      
      // Opcional: Desactivar protección de grabación
      await ScreenProtector.protectDataLeakageOff();
      
      debugPrint('Protección de pantalla desactivada');
    } catch (e) {
      debugPrint('Error al desactivar protección de pantalla: $e');
    }
  }
}