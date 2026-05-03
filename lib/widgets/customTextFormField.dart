import 'package:e_commerce/widgets/customText.dart';
import 'package:flutter/material.dart';

class CustomTextFormField extends StatelessWidget {
  final String text;
  final String hint;
  final TextEditingController controller;
  final FormFieldSetter<String> onSave;
  final FormFieldValidator<String> validator;
  const CustomTextFormField({
    required this.text,
    required this.hint,
    required this.controller,
    required this.onSave,
    required this.validator,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Column(
        children: [
          CustomText(text: text, fontsize: 14, color: Colors.grey.shade900),
          TextFormField(
            onSaved: onSave,
            validator: validator,
            controller: controller,
            decoration: InputDecoration(
              hintText: hint,
              hintStyle: TextStyle(color: Colors.black),
              fillColor: Colors.white,
            ),
          ),
        ],
      ),
    );
  }
}
