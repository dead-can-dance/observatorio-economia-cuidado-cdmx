import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Paleta de MatchAssist. Para cambiar la identidad visual basta con editar estos valores.
/// Colores de la propuesta: 6B4FA0, 9277CF, FBFAFD, F0EDF6, 221D2E y 16131D.
/// verdeProfundo, apagado y borde son tonos derivados de esa paleta (mezclas con sus mismos colores).
class Colores {
  static const verde = Color(0xFF6B4FA0); // morado principal (el nombre se conserva por el resto del código)
  static const verdeProfundo = Color(0xFF3C2E58); // morado oscuro: inicio de los degradados
  static const turquesa = Color(0xFF9277CF); // morado claro: final de los degradados
  static const acento = Color(0xFF9277CF);
  static const fondo = Color(0xFFFBFAFD);
  static const tinta = Color(0xFF221D2E);
  static const noche = Color(0xFF16131D);
  static const apagado = Color(0xFF6A6577);
  static const borde = Color(0xFFDDD7EB);
  static const menta = Color(0xFFF0EDF6); // lavanda suave para fondos de iconos y etiquetas
  static const ambar = Color(0xFFFFE3A3);
  static const error = Color(0xFFB3261E);
}

const degradadoMarca = LinearGradient(
  begin: Alignment.topLeft,
  end: Alignment.bottomRight,
  colors: [Colores.verdeProfundo, Colores.verde, Colores.turquesa],
);

const degradadoAcento = LinearGradient(
  begin: Alignment.topLeft,
  end: Alignment.bottomRight,
  colors: [Color(0xFF9277CF), Color(0xFFB8A6E6)],
);

const _paletasRetrato = <List<Color>>[
  [Color(0xFF6B4FA0), Color(0xFF9277CF)],
  [Color(0xFF3C2E58), Color(0xFF9277CF)],
  [Color(0xFF221D2E), Color(0xFF6B4FA0)],
  [Color(0xFF4F3A7E), Color(0xFF9277CF)],
  [Color(0xFF6B4FA0), Color(0xFFB8A6E6)],
];

/// Un degradado distinto para cada persona (siempre el mismo para el mismo nombre).
LinearGradient degradadoPara(String nombre) {
  final i = nombre.codeUnits.fold<int>(0, (a, b) => a + b) % _paletasRetrato.length;
  return LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: _paletasRetrato[i]);
}

const estiloTitulo = TextStyle(fontSize: 28, fontWeight: FontWeight.w800, color: Colores.tinta, height: 1.15);
const estiloSeccion = TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: Colores.tinta);
const estiloPequeno = TextStyle(fontSize: 13, color: Colores.apagado, height: 1.4);

BoxDecoration decoracionTarjeta({bool sombra = false}) => BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(24),
      border: sombra ? null : Border.all(color: Colores.borde),
      boxShadow: [
        BoxShadow(
          color: Colores.noche.withValues(alpha: sombra ? 0.16 : 0.05),
          blurRadius: sombra ? 28 : 12,
          offset: Offset(0, sombra ? 14 : 4),
        ),
      ],
    );

ThemeData crearTema() {
  final esquema = ColorScheme.fromSeed(seedColor: Colores.verde, primary: Colores.verde);
  OutlineInputBorder borde(Color c, [double ancho = 1]) =>
      OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide(color: c, width: ancho));
  return ThemeData(
    useMaterial3: true,
    colorScheme: esquema,
    fontFamily: GoogleFonts.dmSans().fontFamily,
    scaffoldBackgroundColor: Colores.fondo,
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: Colors.white,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      border: borde(Colores.borde),
      enabledBorder: borde(Colores.borde),
      focusedBorder: borde(Colores.verde, 2),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        minimumSize: const Size.fromHeight(54),
        backgroundColor: Colores.verde,
        shape: const StadiumBorder(),
        textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        minimumSize: const Size.fromHeight(54),
        foregroundColor: Colores.verde,
        side: const BorderSide(color: Colores.verde, width: 1.5),
        shape: const StadiumBorder(),
        textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
      ),
    ),
    navigationBarTheme: NavigationBarThemeData(
      height: 70,
      backgroundColor: Colors.white,
      indicatorColor: Colores.menta,
      indicatorShape: const StadiumBorder(),
      labelTextStyle: WidgetStateProperty.all(const TextStyle(fontSize: 12, fontWeight: FontWeight.w600)),
    ),
  );
}
