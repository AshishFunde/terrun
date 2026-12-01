import 'package:flutter_riverpod/flutter_riverpod.dart';

final navigationProvider = NotifierProvider<NavigationController, int>(
  NavigationController.new,
);

class NavigationController extends Notifier<int> {
  @override
  int build() => 2;

  void changeIndex(int index) {
    state = index;
  }
}
