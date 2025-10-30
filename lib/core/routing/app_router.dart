import 'package:go_router/go_router.dart';
import 'package:ticket_app/Presentation/screens/home/home_screen.dart';
import 'package:ticket_app/Presentation/screens/home/hotels/hotels_screen.dart';
import 'package:ticket_app/Presentation/screens/profile/profile_screen.dart';
import 'package:ticket_app/Presentation/screens/search/search_screen.dart';
import 'package:ticket_app/Presentation/screens/ticket_detail/ticket_detail_screen.dart';
import 'package:ticket_app/core/routing/route_names.dart';

// class AppRouter {
// static Route<dynamic> generateRoute(settings) {
//   switch (settings.name) {
//     case RouteNames.homeScreen:
//       return MaterialPageRoute(builder: (_) => const HomeScreen());
//     case RouteNames.ticketsScreen:
//       return MaterialPageRoute(builder: (_) => const TicketsScreen());
//     case RouteNames.hotelsScreen:
//       return MaterialPageRoute(builder: (_) => const HotelsScreen());
//     case RouteNames.searchScreen:
//       return MaterialPageRoute(builder: (_) => const SearchScreen());
//     default:
//       return MaterialPageRoute(
//         builder: (_) => Scaffold(
//           body: Center(child: Text('No route defined for ${settings.name}')),
//         ),
//       );
//   }
// }
// }
final GoRouter appRouter = GoRouter(
  initialLocation: RouteNames.homeScreen,
  routes: [
    GoRoute(path: RouteNames.homeScreen, builder: (context, state) => const HomeScreen()),
    GoRoute(path: RouteNames.searchScreen, builder: (context, state) => const SearchScreen()),
    GoRoute(path: RouteNames.allTicketScreen, builder: (context, state) => const TicketDetailScreen()),
    GoRoute(path: RouteNames.porifleScreen, builder: (context, state) => const ProfileScreen()),
    GoRoute(path: RouteNames.hotelsScreen, builder: (context, state) => const HotelsScreen()),
  ],
);
