import 'package:flutter/material.dart';
import 'package:ticket_app/core/theme/app_text_style.dart';

class SearchCategorySwitch extends StatelessWidget {
  final String title;
  final bool isSelected;
  final bool isLeft;

  const SearchCategorySwitch({super.key, required this.title, this.isSelected = false, this.isLeft = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(2),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: isLeft ? BorderRadius.only(topLeft: Radius.circular(24), bottomLeft: Radius.circular(24)) : BorderRadius.only(topRight: Radius.circular(24), bottomRight: Radius.circular(24)),
      ),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
        decoration: BoxDecoration(
          color: isSelected ? Colors.white : Colors.grey.shade100,
          borderRadius: isLeft ? BorderRadius.only(topLeft: Radius.circular(24), bottomLeft: Radius.circular(24)) : BorderRadius.only(topRight: Radius.circular(24), bottomRight: Radius.circular(24)),
          boxShadow: [
            BoxShadow(color: Colors.grey.shade100, blurRadius: 1),
          ],
        ),
        child: Text(
          title,
          style: AppTextStyle.headLineStyle3.copyWith(color: isSelected ? Colors.black : Colors.grey),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}
