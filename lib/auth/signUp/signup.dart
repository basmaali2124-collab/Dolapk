import 'package:dolapk/auth/signUp/confirmation_code.dart';
import 'package:dolapk/constants/screen_dimensions.dart';
import 'package:dolapk/functions/navigation.dart';
import 'package:dolapk/widgets/custom_text_form_field.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SignUpWidget extends StatelessWidget {
   SignUpWidget({
    super.key,
    required this.formKey,
    required this.nameController,
    required this.emailController,
    required this.passwordController,
    required this.confirmPasswordController,
    required this.pageController,
  });
  final GlobalKey<FormState> formKey;
  final TextEditingController nameController;
  final TextEditingController emailController;
  final TextEditingController passwordController;
  final TextEditingController confirmPasswordController;
  final PageController pageController;

  final List userData=[];
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(height: ScreenDimensions.screenHeight * 0.05),
        Form(key: formKey,
          child: Column(children: [CustomTextFormField(
       
          labelText: "Name",
          controller: nameController,
          validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "fill the field";
                  }
                  return null;
                },
        ),
        SizedBox(height: 11),
        CustomTextFormField(
        
          labelText: "Email",
          controller: emailController,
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
        SizedBox(height: 11),
        CustomTextFormField(
          isSecure: true,
          labelText: "Password",
          controller: passwordController,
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
        SizedBox(height: 11),
        CustomTextFormField(
          isSecure: true,
          labelText: "Confirm password",
          controller: confirmPasswordController,
           validator: (value) {
             if (value == null || value.isEmpty) {
                    return "fill the field";
                  }
                  if (value!.length<6) {
                    return "password must be more than 6";
                  }
                  if (value!=passwordController.text) {
                    return"password doesn't match";
                  }
                 
                  return null;
                },
        ),],),),
        SizedBox(height: ScreenDimensions.screenHeight * 0.07),
        ElevatedButton(
          style: ElevatedButton.styleFrom(
            fixedSize: Size(
              double.infinity,
              ScreenDimensions.screenHeight * 0.06,
            ),
          ),
          onPressed: ()async { 
            if(formKey.currentState!.validate()){
            SharedPreferences preferences= await SharedPreferences.getInstance();
            preferences.setString('user_name',nameController.text);
            userData.add(preferences.getString('user_name'));
       
            NavigateTo(context, ConfirmationCode());
          }},
          child: Center(child: Text("Next")),
        ),
        SizedBox(height: ScreenDimensions.screenHeight * 0.03),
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
              "Already have an account?",
              style: Theme.of(
                context,
              ).textTheme.bodyMedium!.copyWith(fontWeight: FontWeight.w600),
            ),
            TextButton(
              onPressed: () {pageController.jumpToPage(0);},
              child: Text(
                "Login",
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
