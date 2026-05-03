import 'package:e_commerce/helpers/bloc/user/user_bloc.dart';
import 'package:e_commerce/helpers/bloc/user/user_event.dart';

abstract interface class IUser {
  void getUser();
  void getUserByIt(int id);
}

class UserController implements IUser {
  final UserBloc _userBloc = UserBloc();
  get userBloc => _userBloc;
  @override
  void getUser() {
    Future.delayed(Duration(seconds: 2), () {
      _userBloc.add(GetUser());
    });
  }

  @override
  void getUserByIt(int id) {
    Future.delayed(Duration(seconds: 2), () {
      _userBloc.add(GetUserById(id));
    });
  }
}
