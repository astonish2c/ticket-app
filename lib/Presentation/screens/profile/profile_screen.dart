import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:flutter/material.dart';
import 'package:ticket_app/Presentation/screens/ticket_detail/widgets/ticket_detail_row.dart';
import 'package:ticket_app/core/constants/app_strings.dart';
import 'package:ticket_app/core/theme/app_colors.dart';
import 'package:ticket_app/core/theme/app_text_style.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 70),
              ProfileHeader(),
              SizedBox(height: 40),
              Stack(
                children: [
                  AwardAnnounceSection(),
                  Positioned(
                    top: -35,
                    right: -35,
                    child: Container(
                      width: 100,
                      height: 100,
                      padding: EdgeInsets.all(24),
                      decoration: BoxDecoration(
                        // color: Colors.indigo,
                        border: Border.all(color: Colors.indigo, width: 20),
                        borderRadius: BorderRadius.circular(60),
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 40),
              Text('Accumulated miles', style: AppTextStyle.headLineStyle1),
              SizedBox(height: 40),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('192802', style: AppTextStyle.headLineStyle1.copyWith(fontSize: 52)),
                ],
              ),
              SizedBox(height: 30),
              TicketDetailRow(firstTitle: 'Miles accrued', secondTitle: '23 May 2021', textColor: Colors.grey),
              SizedBox(height: 30),
              TicketDetailRow(firstTitle: '23 042', secondTitle: 'Airline CO'),
              TicketDetailRow(firstTitle: 'Miles', secondTitle: 'Recieved from', textColor: Colors.grey),
              SizedBox(height: 30),
              TicketDetailRow(firstTitle: '52 340', secondTitle: 'Exuma'),
              TicketDetailRow(firstTitle: 'Miles', secondTitle: 'Recieved from', textColor: Colors.grey),
              SizedBox(height: 30),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  TextButton(
                    onPressed: () {},
                    child: Text(
                      'How to get more miles?',
                      style: AppTextStyle.headLineStyle3.copyWith(color: Colors.indigo),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }
}

class AwardAnnounceSection extends StatelessWidget {
  const AwardAnnounceSection({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.indigo.shade300,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(30),
            ),

            child: Icon(
              FluentIcons.lightbulb_filament_24_filled,
              color: Colors.indigo,
              size: 45,
            ),
          ),
          SizedBox(width: 16),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'You\'ve got a new award',
                style: AppTextStyle.headLineStyle2.copyWith(color: Colors.white),
              ),
              Text('You have 150 flights in a year', style: AppTextStyle.headLineStyle3.copyWith(color: Colors.white)),
            ],
          ),
        ],
      ),
    );
  }
}

class ProfileHeader extends StatelessWidget {
  const ProfileHeader({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          height: 120,
          width: 120,
          child: ClipRRect(
            borderRadius: BorderRadiusGeometry.circular(12),
            child: Image.asset(AppStrings.logo),
          ),
        ),
        SizedBox(width: 10),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Text(
              'Book Tickets',
              style: AppTextStyle.headLineStyle1,
            ),
            SizedBox(height: 5),
            Text(
              'New York',
              style: AppTextStyle.headLineStyle3,
            ),
            SizedBox(height: 10),
            Container(
              padding: EdgeInsets.all(5),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(30),
                color: Colors.white,
              ),
              child: Row(
                children: [
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.blue,
                      borderRadius: BorderRadius.circular(30),
                    ),
                    padding: EdgeInsets.all(5),
                    child: Icon(
                      Icons.alarm_on_rounded,
                      color: Colors.white,
                    ),
                  ),
                  SizedBox(width: 5),
                  Text(
                    'Premium Status',
                    style: AppTextStyle.headLineStyle3.copyWith(color: Colors.blue),
                  ),
                  SizedBox(width: 10),
                ],
              ),
            ),
          ],
        ),
        Spacer(),
        TextButton(
          onPressed: () {},
          child: Text('Edit', style: AppTextStyle.headLineStyle3.copyWith(color: Colors.blue)),
        ),
      ],
    );
  }
}
