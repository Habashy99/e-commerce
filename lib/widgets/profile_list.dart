import 'package:e_commerce/widgets/customText.dart';
import 'package:flutter/material.dart';

class ProfileList extends StatelessWidget {
  final String text;
  final IconData sendIcon;
  final IconData? optionalIcon;
  const ProfileList({
    required this.text,
    required this.sendIcon,
    this.optionalIcon,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: Row(
        children: [
          Icon(sendIcon),
          Spacer(),
          CustomText(text: text),
          Spacer(flex: 20),
          Icon(optionalIcon),
        ],
      ),
    );
  }
}
