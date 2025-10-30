import 'package:flutter/material.dart';
import 'package:ticket_app/core/constants/app_strings.dart';
import 'package:ticket_app/core/theme/app_text_style.dart';

class TicketDetailRow extends StatelessWidget {
  final String firstTitle;
  final String secondTitle;

  final Color textColor;

  final bool showVisaCard;

  final bool isBigTitle;

  const TicketDetailRow({
    super.key,
    required this.firstTitle,
    required this.secondTitle,
    this.textColor = Colors.black,
    this.showVisaCard = false,
    this.isBigTitle = false,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        showVisaCard
            ? Row(
                children: [
                  SizedBox(
                    width: 50,
                    height: 50,
                    child: Image.asset(AppStrings.visaCard),
                  ),
                  SizedBox(width: 5),
                ],
              )
            : Text(''),

        Text(
          firstTitle,
          style: isBigTitle ? AppTextStyle.headLineStyle2.copyWith(color: textColor, fontWeight: FontWeight.normal) : AppTextStyle.headLineStyle3.copyWith(color: textColor),
        ),
        Spacer(),
        Text(
          secondTitle,
          style: isBigTitle ? AppTextStyle.headLineStyle2.copyWith(color: textColor, fontWeight: FontWeight.normal) : AppTextStyle.headLineStyle3.copyWith(color: textColor),
        ),
      ],
    );
  }
}
