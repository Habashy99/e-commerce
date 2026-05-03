import 'package:flutter_bloc/flutter_bloc.dart';
part 'bottom_navigation_bar_state.dart';
part 'bottom_navigation_bar_event.dart';

class BottomNavigationBarBloc
    extends Bloc<BottomNavigationBarEvent, BottomNavigationBarState> {
  BottomNavigationBarBloc() : super(BottomNavigationBarInit()) {
    on<BottomNavigationBarChange>((event, emit) {
      emit(BottomNavigationBarUpdate(activeIndex: event.currentIndex));
    });
  }
}
