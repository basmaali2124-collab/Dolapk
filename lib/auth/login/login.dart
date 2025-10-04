import 'package:dolapk/auth/login/forget_pass.dart';
import 'package:dolapk/functions/navigation.dart';
import 'package:dolapk/home/home_page.dart';
import 'package:dolapk/main_page.dart';
import 'package:dolapk/widgets/custom_text_form_field.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:dolapk/constants/screen_dimensions.dart';
class LoginWidget extends StatefulWidget {
  const LoginWidget({
    super.key,
    required this.formKey,
    required this.emailController,
    required this.passwordController,
    required this.pageController,
  });
  final GlobalKey<FormState> formKey;
  final TextEditingController emailController;
  final TextEditingController passwordController;
  final PageController pageController;
  @override
  State<LoginWidget> createState() => _LoginWidgetState();
}

class _LoginWidgetState extends State<LoginWidget> {
  bool forgetPass = false;


  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(height:ScreenDimensions.screenHeight * 0.08),
        Form(
          key: widget.formKey,
          child: Column(
            children: [
              CustomTextFormField(
              
                labelText: "Email",
                controller: widget.emailController,
                validator: (value) {
                   if (value == null || value.isEmpty) {
                    return "fill the field";
                  }
                  if (!value.endsWith("@gmail.com")) {
                    return "enter valid email";
                  }
                 
                  return null;
                },
              ),
              SizedBox(height: 13),

              CustomTextFormField(
                isSecure: true,
                labelText: "Password",
                controller: widget.passwordController,
                validator: (value) {
                   if (value == null || value.isEmpty) {
                    return "fill the field";
                  }
                  if (value!.length<6) {
                    return "password must be more than 6";
                  }
                 
                  return null;
                },
              ),
            ],
          ),
        ),
        Row(
          children: [
            Checkbox(
              value: forgetPass,
              onChanged: (val) {
                setState(() {
                  forgetPass = val!;
                });
              },
            ),
            Text(
              "forget password?",
              style: TextStyle(color: Color(0xFF636363), fontSize: 12),
            ),
            Spacer(),
            TextButton(
              onPressed: () {
                NavigateTo(context, ForgetPass());
              },
              child: Text(
                "Reset password",
                style: TextStyle(
                  color: Theme.of(context).primaryColor,
                  fontSize: 12,
                ),
              ),
            ),
          ],
        ),

        SizedBox(height: ScreenDimensions.screenHeight * 0.06),
        ElevatedButton(
          style: ElevatedButton.styleFrom(
            fixedSize: Size(
              double.infinity,
              ScreenDimensions.screenHeight * 0.06,
            ),
          ),
          onPressed: () {
            if(widget.formKey.currentState!.validate()){NavigateTo(context, MainPage());}
           
          },
          child: Center(child: Text("Login")),
        ),
        SizedBox(height: ScreenDimensions.screenHeight * 0.06),
        Text(
          "-Or continue with-",
          style: Theme.of(
            context,
          ).textTheme.bodyMedium!.copyWith(fontWeight: FontWeight.w600),
        ),
        SizedBox(height: ScreenDimensions.screenHeight * 0.01),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            IconButton(
              onPressed: () {},
              icon: Icon(
                FontAwesomeIcons.facebook,
                size: ScreenDimensions.screenHeight * 0.06,
              ),
            ),
            IconButton(
              onPressed: () {},
              icon: Icon(
                FontAwesomeIcons.pinterest,
                size: ScreenDimensions.screenHeight * 0.06,
              ),
            ),
            IconButton(
              onPressed: () {},
              icon: Icon(
                FontAwesomeIcons.googlePlus,
                size: ScreenDimensions.screenHeight * 0.06,
              ),
            ),
          ],
        ),
        SizedBox(height: ScreenDimensions.screenHeight * 0.01),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "Don't have an account?",
              style: Theme.of(
                context,
              ).textTheme.bodyMedium!.copyWith(fontWeight: FontWeight.w600),
            ),
            TextButton(
              onPressed: () {widget.pageController.jumpToPage(1);},
              child: Text(
                "Sign Up",
                style: TextStyle(
                  color: Theme.of(context).primaryColor,
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
