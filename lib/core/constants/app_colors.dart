import 'package:flutter/material.dart';

class AppColors {
  // Colores primarios
  static const primary = Color(0xFF6366F1);
  static const primaryDark = Color(0xFF4F46E5);
  static const primaryLight = Color(0xFF818CF8);
  
  // Colores secundarios
  static const secondary = Color(0xFFEC4899);
  static const secondaryDark = Color(0xFFDB2777);
  
  // Colores neutrales
  static const background = Color(0xFFF8FAFC);
  static const surface = Colors.white;
  static const cardBackground = Colors.white;
  
  // Colores de textop
  static const textPrimary = Color(0xFF1E293B);
  static const textSecondary = Color(0xFF64748B);
  static const textDisabled = Color(0xFF94A3B8);
  
  // Colores de estatus
  static const success = Color(0xFF10B981);
  static const error = Color(0xFFEF4444);
  static const warning = Color(0xFFF59E0B);
  static const info = Color(0xFF3B82F6);
  
  // Extras
  static const divider = Color(0xFFE2E8F0);
  static const shadow = Color(0x1A000000);
  
  // gradientes
  static const primaryGradient = LinearGradient(
    colors: [primary, primaryLight],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  
  static const secondaryGradient = LinearGradient(
    colors: [secondary, secondaryDark],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}