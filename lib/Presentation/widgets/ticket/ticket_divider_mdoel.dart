import 'package:flutter/material.dart';
import 'package:ticket_app/core/theme/app_colors.dart';

class TicketCutWidget extends StatelessWidget {
  final bool isLeft;

  const TicketCutWidget({super.key, required this.isLeft});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 25,
      width: 25,
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: isLeft ? BorderRadius.only(topRight: Radius.circular(20), bottomRight: Radius.circular(20)) : BorderRadius.only(topLeft: Radius.circular(20), bottomLeft: Radius.circular(20)),
      ),
    );
  }
}
