import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

TextStyle appText({
  required double size,
  Color color = Colors.white,
  FontWeight weight = FontWeight.normal,
  String font = 'dongle',
}) {
  switch (font) {
    case 'alata':
      return GoogleFonts.alata(
        fontSize: size,
        color: color,
        fontWeight: weight,
      );
    case 'donegal':
      return GoogleFonts.donegalOne(
        fontSize: size,
        color: color,
        fontWeight: weight,
      );
    case 'crimson':
      return GoogleFonts.crimsonText(
        fontSize: size,
        color: color,
        fontWeight: weight,
      );
    case 'dynapuff':
      return GoogleFonts.dynaPuff(
        fontSize: size,
        color: color,
        fontWeight: weight,
      );
    case 'amiko':
      return GoogleFonts.amiko(
        fontSize: size,
        color: color,
        fontWeight: weight,
      );
    default:
      return GoogleFonts.dongle(
        fontSize: size,
        color: color,
        fontWeight: weight,
      );
  }
}
