import 'package:flutter/material.dart';
import 'package:ticket_app/core/constants/app_strings.dart';
import 'package:ticket_app/core/theme/app_text_style.dart';

class HomeHeaderWidget extends StatelessWidget {
  const HomeHeaderWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Good Morning!', style: AppTextStyle.headLineStyle3),
            SizedBox(height: 5),
            Text('Book Tickets', style: AppTextStyle.headLineStyle1.copyWith(fontSize: 32)),
          ],
        ),
        Container(
          height: 60,
          width: 60,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            image: const DecorationImage(fit: BoxFit.cover, image: AssetImage(AppStrings.logo)),
          ),
        ),
      ],
    );
  }
}
