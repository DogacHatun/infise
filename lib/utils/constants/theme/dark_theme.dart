import 'package:flutter/material.dart';
import 'package:infise_apps/utils/constants/colors.dart';

ThemeData darkTheme = ThemeData(
    appBarTheme: const AppBarTheme(),
    brightness: Brightness.dark,
    colorScheme: const ColorScheme.dark(
        background: Colors.black,
        primary: AppColors.blackbg,
        secondary: Colors.white));
