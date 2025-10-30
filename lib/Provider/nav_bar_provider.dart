import 'package:flutter_riverpod/legacy.dart';

class NavBarNotifier extends StateNotifier<int> {
  NavBarNotifier() : super(0);

  set currentIndex(int index) {
    state = index;
  }
}

final navBarProvider = StateNotifierProvider<NavBarNotifier, int>((ref) => NavBarNotifier());
