import 'package:flutter/material.dart';
import 'package:ticket_app/core/theme/app_text_style.dart';

class SearchTransitField extends StatelessWidget {
  final IconData icon;
  final String hintText;

  const SearchTransitField({super.key, required this.icon, required this.hintText});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Icon(icon, color: Colors.grey),
          SizedBox(width: 12),
          Text(hintText, style: AppTextStyle.headLineStyle3.copyWith(color: Colors.black)),
        ],
      ),
    );
  }
}
