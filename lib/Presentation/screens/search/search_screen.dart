import 'package:flutter/material.dart';
import 'package:ticket_app/Presentation/screens/search/widgets/search_category_switch.dart';
import 'package:ticket_app/Presentation/screens/search/widgets/search_transit_field.dart';
import 'package:ticket_app/Presentation/widgets/screen_header_title.dart';
import 'package:ticket_app/Presentation/widgets/view_all_section.dart';
import 'package:ticket_app/core/routing/route_names.dart';
import 'package:ticket_app/core/theme/app_text_style.dart';

class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          children: [
            SizedBox(height: 50),
            ScreenHeaderTitle(title: 'What are you looking for?'),
            SizedBox(height: 30),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(child: SearchCategorySwitch(title: 'Airline Tickets', isLeft: true, isSelected: true)),
                Expanded(child: SearchCategorySwitch(title: 'Hotels')),
              ],
            ),
            SizedBox(height: 30),
            SearchTransitField(hintText: 'Departure', icon: Icons.flight_takeoff_rounded),
            SizedBox(height: 10),
            SearchTransitField(hintText: 'Arrival', icon: Icons.flight_land_rounded),
            SizedBox(height: 30),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.indigo),
                child: Text('Find Tickets', style: AppTextStyle.headLineStyle3.copyWith(color: Colors.white)),
                onPressed: () {},
              ),
            ),
            SizedBox(height: 40),
            ViewAllWidget(title: 'Upcoming Flights', routeName: RouteNames.allTicketScreen),
            SizedBox(height: 20),
            SizedBox(
              height: 400,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(24)),
                      child: Column(
                        children: [
                          Container(
                            height: 200,
                            width: 200,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12),
                              image: DecorationImage(
                                fit: BoxFit.cover,
                                image: AssetImage('assets/images/plane_sit.jpg'),
                              ),
                            ),
                          ),
                          SizedBox(height: 10),
                          Text(
                            '20% discount on the early booking of this flight. Don\'t miss.',
                            style: AppTextStyle.headLineStyle2,
                          ),
                        ],
                      ),
                    ),
                  ),
                  Expanded(
                    child: Column(
                      children: [
                        Container(
                          padding: EdgeInsets.all(12),
                          margin: const EdgeInsets.only(left: 10),
                          decoration: BoxDecoration(
                            color: Colors.tealAccent.shade700,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Discount\nfor survey',
                                style: AppTextStyle.headLineStyle2.copyWith(color: Colors.white),
                                // textAlign: TextAlign.center,
                              ),
                              SizedBox(height: 10),
                              Text(
                                'Take the survey about our services and get discount',
                                style: AppTextStyle.headLineStyle3.copyWith(color: Colors.white),
                                // textAlign: TextAlign.start,
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: 20),
                        Expanded(
                          child: Container(
                            width: double.infinity,
                            padding: EdgeInsets.all(12),
                            margin: const EdgeInsets.only(left: 10),
                            decoration: BoxDecoration(
                              color: Colors.deepOrange,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text('Take Love', style: AppTextStyle.headLineStyle2.copyWith(color: Colors.white)),
                                SizedBox(height: 10),
                                Icon(Icons.favorite, color: Colors.white, size: 30),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}
