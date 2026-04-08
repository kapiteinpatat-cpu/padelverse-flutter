import 'package:flutter/material.dart';

Color rankingKleur(String ranking) {
  switch (ranking) {
    case 'P200':  return const Color(0xFF78909C);
    case 'P400':  return const Color(0xFF2D6A4F);
    case 'P500':  return const Color(0xFF1565C0);
    case 'P700':  return const Color(0xFF6A1B9A);
    case 'P1000': return const Color(0xFFB71C1C);
    default:     return const Color(0xFF2D6A4F);
  }
}

String rankingLabel(String ranking) {
  switch (ranking) {
    case 'P200':  return 'Beginner';
    case 'P400':  return 'Gemiddeld';
    case 'P500':  return 'Gevorderd';
    case 'P700':  return 'Expert';
    case 'P1000': return 'Pro';
    default:     return ranking;
  }
}
