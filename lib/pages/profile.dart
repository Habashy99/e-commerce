import 'package:e_commerce/helpers/bloc/user/user_bloc.dart';
import 'package:e_commerce/helpers/bloc/user/user_state.dart';
import 'package:e_commerce/helpers/controllers/user_controller.dart';
import 'package:e_commerce/widgets/customText.dart';
import 'package:e_commerce/widgets/profile_list.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class Profile extends StatefulWidget {
  const Profile({super.key});

  @override
  State<Profile> createState() => _ProfileState();
}

class _ProfileState extends State<Profile> {
  final UserController _userController = UserController();
  @override
  void initState() {
    _userController.getUser();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<UserBloc, UserState>(
      bloc: _userController.userBloc,
      builder: (context, state) {
        if (state is UserInit) {
          return const Text("Initial State");
        }
        if (state is UserLoading) {
          return const Center(child: CircularProgressIndicator());
        }
        if (state is UserLoaded) {
          return Scaffold(
            body: SizedBox(
              child: Padding(
                padding: const EdgeInsets.only(top: 50, right: 30, left: 30),
                child: Column(
                  children: [
                    Row(
                      children: [
                        SizedBox(
                          width: 120,
                          height: 120,
                          child: Image.asset(
                            state.user.image,
                            fit: BoxFit.cover,
                          ),
                        ),
                        SizedBox(width: 24),
                        Column(
                          children: [
                            CustomText(text: state.user.name, fontsize: 26),
                            SizedBox(height: 16),
                            CustomText(text: state.user.email),
                          ],
                        ),
                      ],
                    ),
                    SizedBox(height: 90),
                    ProfileList(
                      text: "Edit Profile",
                      sendIcon: Icons.person_pin_circle,
                      optionalIcon: Icons.arrow_forward_ios_outlined,
                    ),
                    SizedBox(height: 30),
                    ProfileList(
                      text: "Shipping Address",
                      sendIcon: Icons.location_city,
                      optionalIcon: Icons.arrow_forward_ios_outlined,
                    ),
                    SizedBox(height: 30),
                    ProfileList(
                      text: "Order History",
                      sendIcon: Icons.lock_clock_rounded,
                      optionalIcon: Icons.arrow_forward_ios_outlined,
                    ),
                    SizedBox(height: 30),
                    ProfileList(
                      text: "Cards",
                      sendIcon: Icons.card_travel_sharp,
                      optionalIcon: Icons.arrow_forward_ios_outlined,
                    ),
                    SizedBox(height: 30),
                    ProfileList(
                      text: "Notifications",
                      sendIcon: Icons.alarm,
                      optionalIcon: Icons.arrow_forward_ios_outlined,
                    ),
                    SizedBox(height: 30),
                    ProfileList(
                      text: "Log Out",
                      sendIcon: Icons.door_back_door,
                    ),
                    SizedBox(height: 30),
                  ],
                ),
              ),
            ),
          );
        }
        return Center(child: Text("here i am"));
      },
    );
  }
}
