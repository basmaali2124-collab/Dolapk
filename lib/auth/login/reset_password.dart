import 'package:dolapk/auth/login/pass_changed_success.dart';
import 'package:dolapk/constants/screen_dimensions.dart';
import 'package:dolapk/functions/navigation.dart';
import 'package:dolapk/widgets/custom_text_form_field.dart';
import 'package:flutter/material.dart';

class ResetPassword extends StatefulWidget{
  const ResetPassword({super.key});

  @override
  State<ResetPassword> createState() => _ResetPasswordState();
}

class _ResetPasswordState extends State<ResetPassword> {

  final TextEditingController _PasswordController =TextEditingController();
  final TextEditingController _ConfirmPasswordController =TextEditingController();
  GlobalKey<FormState>formKey=GlobalKey();
  @override
  void dispose() {
    _PasswordController.dispose();
    _ConfirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context){
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Center(child: Column(mainAxisAlignment: MainAxisAlignment.center,children: [
          Text("Reset Password",style: Theme.of(context).textTheme.headlineMedium,),
          SizedBox(height: ScreenDimensions.screenHeight*0.06,),
          Form(key: formKey,
            child: Column(children: [
          SizedBox(height: 8),
          CustomTextFormField(
            isSecure: true,
            labelText: "New password",
            controller: _PasswordController,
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
          SizedBox(height: 8),
          CustomTextFormField(
            isSecure: true,
            labelText: "Confirm new password",
            controller: _ConfirmPasswordController,
             validator: (value) {
               if (value == null || value.isEmpty) {
                      return "fill the field";
                    }
                    if (value!.length<6) {
                      return "password must be more than 6";
                    }
                    if (value!=_PasswordController.text) {
                      return"password doesn't match";
                    }
                   
                    return null;
                  },
          ),],),),
           SizedBox(height: ScreenDimensions.screenHeight*0.06,),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              fixedSize: Size(
                double.infinity,
                ScreenDimensions.screenHeight * 0.06,
              ),
            ),
            onPressed: () { if(formKey.currentState!.validate()){
              NavigateTo(context, PassChangedSuccess());
            }},
            child: Center(child: Text("Save")),
          ),
        ],),),
      ),
    );
  }
}