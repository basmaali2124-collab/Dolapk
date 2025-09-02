import 'package:dolapk/auth/login/confirm_acc.dart';
import 'package:dolapk/functions/navigation.dart';
import 'package:dolapk/widgets/custom_text_form_field.dart';
import 'package:flutter/material.dart';

class ForgetPass extends StatefulWidget {
  const ForgetPass({super.key});

  @override
  State<ForgetPass> createState() => _ForgetPassState();
}

class _ForgetPassState extends State<ForgetPass> {
  final TextEditingController _emailController = TextEditingController();
GlobalKey<FormState> forgetKey=GlobalKey();
  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "Forget Password",
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              SizedBox(height: 10),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(
                  "Please, Enter your email and we will sent your confirmation code via email",
                  style: Theme.of(context).textTheme.bodyMedium,
                  textAlign: TextAlign.center,
                ),
              ),
              SizedBox(height: 30),
              Form( key: forgetKey,
                child: CustomTextFormField(
                 
                 
                  labelText: "Email",
                  controller: _emailController,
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
              ),
              SizedBox(height: 30),
              ElevatedButton(
                onPressed: () {
                  if(forgetKey.currentState!.validate()){  NavigateTo(context, ConfirmAcc());}
                
               
                },
                child: Center(child: Text("Sent")),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
