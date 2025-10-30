import 'package:flutter/material.dart';
import 'package:ticket_app/core/theme/app_text_style.dart';

class ScreenHeaderTitle extends StatelessWidget {
  final String title;

  const ScreenHeaderTitle({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Wrap(
      children: [
        Text(title, style: AppTextStyle.headLineStyle1.copyWith(fontSize: 45)),
      ],
    );
  }
}
