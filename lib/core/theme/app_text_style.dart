import 'package:flutter/material.dart';
import 'package:ticket_app/core/theme/app_colors.dart';

class AppTextStyle {
  static const TextStyle textStyle = TextStyle(
    fontSize: 14,
    color: AppColors.textColor,
  );
  static const TextStyle headLineStyle1 = TextStyle(
    fontSize: 26,
    color: AppColors.textColor,
    fontWeight: FontWeight.bold,
  );
  static const TextStyle headLineStyle2 = TextStyle(
    fontSize: 21,
    color: AppColors.textColor,
    fontWeight: FontWeight.bold,
  );
  static const TextStyle headLineStyle3 = TextStyle(
    fontSize: 16,
    color: AppColors.textColorSecondary,
    fontWeight: FontWeight.w500,
  );
}
