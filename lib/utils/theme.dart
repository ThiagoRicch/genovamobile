import 'package:flutter/material.dart';

// Definindo a cor primária para consistência
const MaterialColor primaryColor = Colors.blueGrey;

// --------------------------------------------------------------------------
// TEMA CLARO (LIGHT THEME)
// --------------------------------------------------------------------------
final ThemeData lightTheme = ThemeData(
  // 1. Configurações básicas
  brightness: Brightness.light,
  primarySwatch: primaryColor,
  colorScheme: ColorScheme.light(
    primary: primaryColor,
    secondary: primaryColor.shade800,
    surface: Colors.white,
    background: Colors.grey.shade50,
    error: Colors.red,
  ),
  scaffoldBackgroundColor: Colors.grey.shade50,

  // 2. Configurações de Componentes
  appBarTheme: AppBarTheme(
    color: primaryColor.shade700,
    foregroundColor: Colors.white,
    elevation: 0,
    centerTitle: true,
  ),

  // *** CORREÇÃO AQUI: Trocando CardTheme para CardThemeData ***
  cardTheme: CardThemeData(
    elevation: 2,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
    color: Colors.white,
  ),

  // Estilo do Botão
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: primaryColor,
      foregroundColor: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 20),
      elevation: 3,
    ),
  ),

  // Estilo para o BottomNavigationBar
  bottomNavigationBarTheme: BottomNavigationBarThemeData(
    type: BottomNavigationBarType.fixed,
    backgroundColor: Colors.white,
    selectedItemColor: primaryColor,
    unselectedItemColor: Colors.grey.shade600,
    elevation: 8,
  ),
);

// --------------------------------------------------------------------------
// TEMA ESCURO (DARK THEME)
// --------------------------------------------------------------------------
final ThemeData darkTheme = ThemeData(
  // 1. Configurações básicas
  brightness: Brightness.dark,
  primarySwatch: primaryColor,
  colorScheme: ColorScheme.dark(
    primary: primaryColor.shade300,
    secondary: primaryColor.shade200,
    surface: Colors.grey.shade800,
    background: Colors.black,
    error: Colors.redAccent,
  ),
  scaffoldBackgroundColor: Colors.black,

  // 2. Configurações de Componentes
  appBarTheme: AppBarTheme(
    color: Colors.grey.shade900,
    foregroundColor: Colors.white,
    elevation: 0,
    centerTitle: true,
  ),

  // *** CORREÇÃO AQUI: Trocando CardTheme para CardThemeData ***
  cardTheme: CardThemeData(
    elevation: 4,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
    color: Colors.grey.shade900,
  ),

  // Estilo do Botão
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: primaryColor.shade700,
      foregroundColor: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 20),
      elevation: 5,
    ),
  ),

  // Estilo para o BottomNavigationBar
  bottomNavigationBarTheme: BottomNavigationBarThemeData(
    type: BottomNavigationBarType.fixed,
    backgroundColor: Colors.grey.shade900,
    selectedItemColor: primaryColor.shade300,
    unselectedItemColor: Colors.grey.shade400,
    elevation: 8,
  ),
);