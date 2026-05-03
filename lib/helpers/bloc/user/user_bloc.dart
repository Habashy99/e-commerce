import 'package:e_commerce/helpers/bloc/user/user_event.dart';
import 'package:e_commerce/helpers/bloc/user/user_state.dart';
import 'package:e_commerce/helpers/repository/api_user_repository.dart';
import 'package:e_commerce/model/user.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class UserBloc extends Bloc<UserEvent, UserState> {
  UserBloc() : super(UserInit()) {
    final ApiUserRepository apiUserRepository = ApiUserRepository();

    on((event, emit) async {
      if (event is GetUser) {
        try {
          emit(UserLoading());
          final UserModel? user = await apiUserRepository.fetchUser();
          if (user != null) {
            emit(UserLoaded(user: user));
          }
        } catch (error) {
          print(error);
        }
      }
      if (event is GetUserById) {
        try {
          emit(UserLoading());
          final UserModel? user = await apiUserRepository.fetchUserById(
            event.id,
          );
          if (user != null) {
            emit(UserLoaded(user: user));
          }
        } catch (error) {
          print(error);
        }
      }
    });
  }
}
