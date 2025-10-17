import 'package:flutter/material.dart';

// Color primario: #340A6B (Morado Oscuro)
const Color primaryColor = Color(0xFF340A6B);

class AppTheme {
  // Configuración de Theme Data utilizando Material 3
  static final ThemeData appTheme = ThemeData(
    useMaterial3: true,
    // Define el esquema de colores principal basado en el color semilla
    colorScheme: ColorScheme.fromSeed(
      seedColor: primaryColor,
      brightness: Brightness.light,
    ),
    // Estilo para la barra superior (AppBar)
    appBarTheme: const AppBarTheme(
      backgroundColor: primaryColor,
      foregroundColor: Colors.white, // Color del texto e iconos en el AppBar
    ),
    // Estilo para los campos de entrada de texto (TextFormField)
    inputDecorationTheme: const InputDecorationTheme(
      border: OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(12))),
    ),
  );

  // Método estático para envolver la aplicación con el tema
  static MaterialApp setup({required Widget child}) {
    return MaterialApp(
      title: 'Max Number App',
      debugShowCheckedModeBanner: false, // Oculta el banner de "DEBUG"
      theme: appTheme,
      home: child,
    );
  }
}
