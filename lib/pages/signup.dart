import 'package:e_commerce/pages/home.dart';
import 'package:e_commerce/widgets/customButton.dart';
import 'package:e_commerce/widgets/customText.dart';
import 'package:e_commerce/widgets/customTextFormField.dart';
import 'package:flutter/material.dart';

class Signup extends StatefulWidget {
  const Signup({super.key});

  @override
  State<Signup> createState() => _SignupState();
}

class _SignupState extends State<Signup> {
  @override
  Widget build(BuildContext context) {
    final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
    final nameController = TextEditingController();
    final emailController = TextEditingController();
    final passwordController = TextEditingController();
    @override
    void dispose() {
      nameController.dispose();
      emailController.dispose();
      passwordController.dispose();
      super.dispose();
    }

    return Scaffold(
      body: Padding(
        padding: EdgeInsets.only(top: 50, right: 20, left: 20),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              CustomText(text: "sign up", fontsize: 30),
              SizedBox(height: 40),
              CustomTextFormField(
                text: "Name",
                hint: "Abdelrahman Abdelgelil",
                controller: nameController,
                onSave: (value) {},
                validator: (value) {
                  if (value == null) {
                    print("ERROR");
                  }
                },
              ),
              SizedBox(height: 40),
              CustomTextFormField(
                text: "Email",
                hint: "test@test.com",
                controller: emailController,
                onSave: (value) {},
                validator: (value) {
                  if (value == null) {
                    print("ERROR");
                  }
                },
              ),
              SizedBox(height: 40),
              CustomTextFormField(
                text: 'Password',
                hint: '**********',
                controller: passwordController,
                onSave: (value) {},
                validator: (value) {
                  if (value == null) {
                    print('error');
                  }
                },
              ),
              SizedBox(height: 40),
              CustomButton(
                onPress: () {
                  _formKey.currentState!.save();
                  Navigator.of(context).pushReplacement(
                    MaterialPageRoute(builder: (ctx) => Home()),
                  );
                },
                text: 'SIGN UP',
              ),
            ],
          ),
        ),
      ),
    );
  }
}
