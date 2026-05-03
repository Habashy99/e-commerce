part of "bottom_navigation_bar_bloc.dart";

class BottomNavigationBarState {
  final int index;
  BottomNavigationBarState({required this.index});
}

class BottomNavigationBarInit extends BottomNavigationBarState {
  BottomNavigationBarInit() : super(index: 0);
}

class BottomNavigationBarUpdate extends BottomNavigationBarState {
  final int activeIndex;
  BottomNavigationBarUpdate({required this.activeIndex})
    : super(index: activeIndex);
}
