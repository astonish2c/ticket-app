import 'package:flutter/material.dart';
import 'package:ticket_app/Presentation/screens/home/widgets/home_welcome_widget.dart';
import 'package:ticket_app/Presentation/widgets/hotel_widget.dart';
import 'package:ticket_app/Presentation/widgets/search_widget.dart';
import 'package:ticket_app/Presentation/widgets/ticket/ticket_model.dart';
import 'package:ticket_app/Presentation/widgets/view_all_section.dart';
import 'package:ticket_app/core/routing/route_names.dart';
import 'package:ticket_app/data/dummy_data.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: SingleChildScrollView(
        scrollDirection: Axis.vertical,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 80),
            HomeHeaderWidget(),
            SizedBox(height: 20),
            SearchWidget(),
            SizedBox(height: 40),
            ViewAllWidget(title: 'Upcoming Flights', routeName: RouteNames.allTicketScreen),
            SizedBox(height: 20),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: ticketList.map(
                  (ticket) {
                    int index = ticketList.indexOf(ticket);
                    return GestureDetector(
                      child: TicketWidget(ticket: ticket),
                      onTap: () => Navigator.pushNamed(context, RouteNames.ticketDetailScreen, arguments: {'ticket': ticket, 'index': index}),
                    );
                  },
                ).toList(),
              ),
            ),
            SizedBox(height: 40),
            ViewAllWidget(title: 'Hotels', routeName: RouteNames.hotelsScreen),
            SizedBox(height: 20),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: hotelList.map(
                  (hotel) {
                    final index = hotelList.indexOf(hotel);
                    return GestureDetector(
                      onTap: () {
                        Navigator.pushNamed(context, RouteNames.hotelDetailScreen, arguments: {'hotel': hotelList[index]});
                      },
                      child: HotelWidget(hotel: hotel),
                    );
                  },
                ).toList(),
              ),
            ),
            SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}
