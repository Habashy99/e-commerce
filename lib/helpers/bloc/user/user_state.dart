import 'package:e_commerce/model/user.dart';
import 'package:equatable/equatable.dart';

class UserState extends Equatable {
  const UserState();
  @override
  List<Object?> get props => [];
}

class UserInit extends UserState {}

class UserLoading extends UserState {}

class UserLoaded extends UserState {
  final UserModel user;
  const UserLoaded({required this.user});
}
