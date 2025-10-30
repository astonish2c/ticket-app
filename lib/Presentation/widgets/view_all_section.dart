import 'package:flutter/material.dart';
import 'package:ticket_app/core/theme/app_colors.dart';
import 'package:ticket_app/core/theme/app_text_style.dart';

class ViewAllWidget extends StatelessWidget {
  final String title;
  final String routeName;

  const ViewAllWidget({super.key, required this.title, required this.routeName});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.center,

      children: [
        Text(title, style: AppTextStyle.headLineStyle2),
        InkWell(
          child: Text('View All', style: AppTextStyle.headLineStyle3.copyWith(color: AppColors.primary)),
          onTap: () => Navigator.pushNamed(context, routeName),
        ),
      ],
    );
  }
}
