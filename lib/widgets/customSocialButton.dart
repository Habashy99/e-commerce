import 'package:e_commerce/widgets/customText.dart';
import 'package:flutter/material.dart';

class CustomSocialButton extends StatelessWidget {
  final String text;
  final String imageName;
  final VoidCallback onPress;
  const CustomSocialButton({
    required this.text,
    required this.imageName,
    required this.onPress,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(11),
        color: Colors.grey.shade50,
      ),
      child: TextButton(
        onPressed: onPress,
        child: Row(
          children: [
            Image.asset(imageName),
            SizedBox(width: 100),
            CustomText(text: text),
          ],
        ),
      ),
    );
  }
}
