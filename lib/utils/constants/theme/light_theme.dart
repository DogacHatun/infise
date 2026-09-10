import 'package:flutter/material.dart';
import 'package:infise_apps/utils/constants/colors.dart';

ThemeData lightTheme = ThemeData(
    appBarTheme: const AppBarTheme(),
    brightness: Brightness.light,
    colorScheme: const ColorScheme.light(
      background: AppColors.appwhite,
      primary: Color.fromARGB(255, 207, 207, 207),
      secondary: Colors.black,
    ));
