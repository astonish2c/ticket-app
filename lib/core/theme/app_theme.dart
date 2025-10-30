import 'package:flutter/material.dart';
import 'package:ticket_app/core/theme/app_button_style.dart';
import 'package:ticket_app/core/theme/app_colors.dart';

final ThemeData themeData = ThemeData(
  colorScheme: ColorScheme.fromSeed(seedColor: AppColors.primary),
  useMaterial3: true,
  elevatedButtonTheme: AppButtonStyle.elevatedButtonThemeData,
);
