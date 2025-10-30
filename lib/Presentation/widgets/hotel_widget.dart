import 'package:flutter/material.dart';
import 'package:ticket_app/core/theme/app_text_style.dart';

class HotelWidget extends StatelessWidget {
  final Map<String, dynamic> hotel;

  const HotelWidget({super.key, required this.hotel});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 250,
      padding: EdgeInsets.all(16),
      margin: EdgeInsets.only(right: 16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        color: Colors.indigo.shade300,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            height: 180,
            width: double.infinity,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.asset(
                '${hotel['image']}',
                fit: BoxFit.cover,
              ),
            ),
          ),
          SizedBox(height: 10),
          Text('${hotel["place"]}', style: AppTextStyle.headLineStyle2.copyWith(color: Colors.grey[300])),
          SizedBox(height: 10),
          Text('${hotel["destination"]}', style: AppTextStyle.headLineStyle3.copyWith(color: Colors.grey[100])),
          SizedBox(height: 10),
          Text('\$${hotel["price"]}/night', style: AppTextStyle.headLineStyle1.copyWith(color: Colors.grey[300])),
          SizedBox(height: 20),
        ],
      ),
    );
  }
}
