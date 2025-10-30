import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ticket_app/Presentation/screens/home/home_screen.dart';
import 'package:ticket_app/Presentation/screens/profile/profile_screen.dart';
import 'package:ticket_app/Presentation/screens/search/search_screen.dart';
import 'package:ticket_app/Presentation/screens/ticket_detail/ticket_detail_screen.dart';
import 'package:ticket_app/Provider/nav_bar_provider.dart';
import 'package:ticket_app/core/theme/app_colors.dart';

class BottomNavBar extends ConsumerWidget {
  BottomNavBar({super.key});

  //   @override
  //   State<BottomNavBar> createState() => _BottomNavBarState();
  // }

  // class _BottomNavBarState extends State<BottomNavBar> {
  //   int _currentIndex = 0;

  final List<Widget> _screens = [HomeScreen(), SearchScreen(), TicketDetailScreen(), ProfileScreen()];

  //   void _onTap(int index) {
  //     setState(() {
  //       _currentIndex = index;
  //     });
  //   }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final something = ref.watch(navBarProvider);

    return Scaffold(
      body: _screens[something],
      backgroundColor: AppColors.background,
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.white,
        selectedItemColor: Colors.indigo,
        unselectedItemColor: Colors.grey,
        showSelectedLabels: false,
        showUnselectedLabels: false,
        onTap: (index) => ref.read(navBarProvider.notifier).currentIndex = index,
        currentIndex: ref.watch(navBarProvider.select((value) => value)),
        items: [
          BottomNavigationBarItem(
            icon: Icon(FluentIcons.home_24_filled),
            label: 'home',
          ),
          BottomNavigationBarItem(
            icon: Icon(FluentIcons.search_24_filled),
            label: 'search',
          ),
          BottomNavigationBarItem(
            icon: Icon(FluentIcons.ticket_horizontal_24_filled),
            label: 'tickets',
          ),
          BottomNavigationBarItem(
            icon: Icon(FluentIcons.person_24_filled),
            label: 'profile',
          ),
        ],
      ),
    );
  }
}
