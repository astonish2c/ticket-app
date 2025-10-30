import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ticket_app/Presentation/screens/all_ticket_screen/all_ticket_screen.dart';
import 'package:ticket_app/Presentation/screens/home/hotels/hotel_detail_screen.dart';
import 'package:ticket_app/Presentation/screens/home/hotels/hotels_screen.dart';
import 'package:ticket_app/Presentation/screens/profile/profile_screen.dart';
import 'package:ticket_app/Presentation/screens/search/search_screen.dart';
import 'package:ticket_app/Presentation/screens/ticket_detail/ticket_detail_screen.dart';
import 'package:ticket_app/Presentation/widgets/bottom_nav_bar.dart';
import 'package:ticket_app/core/routing/route_names.dart';
import 'package:ticket_app/core/theme/app_theme.dart';

void main() {
  runApp(ProviderScope(child: const App()));
}

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Ticket app',
      theme: themeData,
      routes: {
        '/': (context) => BottomNavBar(),
        RouteNames.searchScreen: (context) => SearchScreen(),
        RouteNames.ticketDetailScreen: (context) => TicketDetailScreen(),
        RouteNames.allTicketScreen: (context) => AllTicketScreen(),
        RouteNames.porifleScreen: (context) => ProfileScreen(),
        RouteNames.hotelsScreen: (context) => HotelsScreen(),
        RouteNames.hotelDetailScreen: (context) => HotelDetailScreen(),
      },
    );
  }
}
