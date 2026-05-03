import 'package:e_commerce/pages/home.dart';
import 'package:e_commerce/pages/signup.dart';
import 'package:e_commerce/widgets/customButton.dart';
import 'package:e_commerce/widgets/customSocialButton.dart';
import 'package:e_commerce/widgets/customText.dart';
import 'package:e_commerce/widgets/customTextFormField.dart';
import 'package:flutter/material.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  @override
  Widget build(BuildContext context) {
    final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
    final emailController = TextEditingController();
    final passwordController = TextEditingController();
    @override
    void dispose() {
      emailController.dispose();
      passwordController.dispose();
      super.dispose();
    }

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(backgroundColor: Colors.white, elevation: 0.0),
      body: Padding(
        padding: EdgeInsets.only(top: 50, right: 20, left: 20),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  CustomText(text: "welcome", fontsize: 30),
                  GestureDetector(
                    onTap: () {
                      Navigator.of(
                        context,
                      ).push(MaterialPageRoute(builder: (ctx) => Signup()));
                    },
                    child: CustomText(
                      text: "Signup",
                      fontsize: 18,
                      color: Color.fromRGBO(0, 197, 105, 1),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 10),
              CustomText(
                text: 'Sign in to Continue',
                fontsize: 14,
                color: Colors.grey,
              ),
              SizedBox(height: 30),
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
              SizedBox(height: 20),
              CustomText(
                text: 'Forgot Password?',
                fontsize: 14,
                alignment: Alignment.topRight,
              ),
              SizedBox(height: 15),
              CustomButton(
                onPress: () {
                  _formKey.currentState!.save();
                  Navigator.of(context).pushReplacement(
                    MaterialPageRoute(builder: (ctx) => Home()),
                  );
                },
                text: 'SIGN IN',
              ),
              SizedBox(height: 40),
              CustomText(text: '-OR-', alignment: Alignment.center),
              SizedBox(height: 40),
              CustomSocialButton(
                text: 'Sign In with Facebook',
                onPress: () {},
                imageName: 'assets/images/facebook.png',
              ),
              SizedBox(height: 40),
              CustomSocialButton(
                text: 'Sign In with Google',
                onPress: () {},
                imageName: 'assets/images/google.png',
              ),
            ],
          ),
        ),
      ),
    );
  }
}
