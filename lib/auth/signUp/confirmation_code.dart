import 'package:dolapk/auth/signUp/regester_success.dart';
import 'package:dolapk/functions/navigation.dart';
import 'package:dolapk/packges/pinput_packge.dart';
import 'package:flutter/material.dart';

class ConfirmationCode extends StatefulWidget {
  const ConfirmationCode({super.key});

  @override
  State<ConfirmationCode> createState() => _ConfirmationCodeState();
}

class _ConfirmationCodeState extends State<ConfirmationCode> {
  GlobalKey<FormState> confirmKey = GlobalKey();
  final TextEditingController _verificationController = TextEditingController();

  @override
  void dispose() {
    _verificationController.dispose();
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
                "Confirm account",
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              SizedBox(height: 10),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(
                  "The verification code was sent via email",
                  style: Theme.of(context).textTheme.bodyMedium,
                  textAlign: TextAlign.center,
                ),
              ),
              SizedBox(height: 30),
              Form(
                key: confirmKey,
                child: VerificationPackge(),
              ),
              SizedBox(height: 30),

              ElevatedButton(
                onPressed: () {
                  if (confirmKey.currentState!.validate()) {
                    NavigateTo(context,RegesterSuccess());
                  }
                },
                child: Center(child: Text("Sign UP")),
              ),
              TextButton(
                onPressed: () {},
                child: Text(
                  "Resend code",
                  style: Theme.of(
                    context,
                  ).textTheme.headlineMedium!.copyWith(fontSize: 14),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

