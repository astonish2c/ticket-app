import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:flutter/material.dart';
import 'package:ticket_app/core/theme/app_text_style.dart';

class SearchWidget extends StatelessWidget {
  const SearchWidget({super.key});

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
          Icon(FluentIcons.search_24_regular, color: Colors.grey),
          SizedBox(width: 5),
          Text(
            'Search',
            style: AppTextStyle.headLineStyle3.copyWith(color: Colors.grey),
          ),
        ],
      ),
    );
  }
}
