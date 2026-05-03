part of "bottom_navigation_bar_bloc.dart";

sealed class BottomNavigationBarEvent {}

//create event
final class BottomNavigationBarChange extends BottomNavigationBarEvent {
  final int currentIndex;
  BottomNavigationBarChange({required this.currentIndex});
}
