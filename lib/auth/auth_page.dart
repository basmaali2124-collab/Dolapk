import 'package:dolapk/auth/login/login.dart';
import 'package:dolapk/auth/signUp/signup.dart';
import 'package:dolapk/constants/screen_dimensions.dart';
import 'package:flutter/material.dart';

class AuthPage extends StatefulWidget {
  const AuthPage({super.key});

  @override
  State<AuthPage> createState() => _AuthPageState();
}

class _AuthPageState extends State<AuthPage> {
  bool login_pressed = true;
  bool signup_pressed = false;
  bool is_secure = true;

  final TextEditingController _loginPasswordController =
      TextEditingController();
  final TextEditingController _loginEmailController = TextEditingController();
  final TextEditingController _signupPasswordController =
      TextEditingController();
  final TextEditingController _signupEmailController = TextEditingController();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _ConfirmPasswordController =
      TextEditingController();

  final PageController _controller = PageController();

  GlobalKey<FormState> loginKey = GlobalKey();
  GlobalKey<FormState> signupKey = GlobalKey();

  @override
  void dispose() {
    _nameController.dispose();
    _loginEmailController.dispose();
    _loginPasswordController.dispose();
    _signupEmailController.dispose();
    _signupPasswordController.dispose();
    _ConfirmPasswordController.dispose();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.only(top: 45, left: 15, right: 15),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.only(top: 10,bottom: 10),
                child: Container(
                  height: 40,
                  decoration: BoxDecoration(
                    border: Border.all(color: Theme.of(context).primaryColor),
                    borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(10),
                      topRight: Radius.circular(10),
                    ),
                  ),
                  child: Row(
                    children: [
                    
                    Expanded  (
                              
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            shape: RoundedRectangleBorder(
                              borderRadius: login_pressed
                                  ? BorderRadius.only(
                                      bottomLeft: Radius.circular(8),
                                      topRight: Radius.circular(8),
                                    )
                                  : BorderRadius.only(
                                      bottomLeft: Radius.circular(8),
                                    ),
                            ),
                            backgroundColor: login_pressed
                                ? Theme.of(context).primaryColor
                                : Colors.white,
                            foregroundColor: login_pressed
                                ? Colors.white
                                : Theme.of(context).primaryColor,
                            elevation: 0.0,
                            shadowColor: Colors.transparent,
                          ),
                          onPressed: () {
                            setState(() {
                              login_pressed =true;
                              signup_pressed =false;
                            });
                            _controller.jumpToPage(0);
                          },
                  
                          child: Center(
                            child: Text("Login", style: TextStyle(fontSize: 17)),
                          ),
                        ),
                      ),
                     
                    Expanded  (
                    
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            shape: RoundedRectangleBorder(
                              borderRadius: signup_pressed
                                  ? BorderRadius.only(
                                      bottomLeft: Radius.circular(8),
                                      topRight: Radius.circular(8),
                                    )
                                  : BorderRadius.only(
                                      topRight: Radius.circular(8),
                                    ),
                            ),
                            backgroundColor: signup_pressed
                                ? Theme.of(context).primaryColor
                                : Colors.white,
                            foregroundColor: signup_pressed
                                ? Colors.white
                                : Theme.of(context).primaryColor,
                            elevation: 0.0,
                            shadowColor: Colors.transparent,
                          ),
                          onPressed: () {
                            setState(() {
                              signup_pressed = true;
                              login_pressed =false; 
                            });
                            _controller.jumpToPage(1);
                          },
                  
                          child: Center(
                            child: Text(
                              "Sign Up",
                              style: TextStyle(fontSize: 17),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              Center(
                child: SizedBox(
                  height:
                      ScreenDimensions.screenHeight -
                      MediaQuery.of(context).padding.top -
                      45,
                  child: PageView(
                    controller: _controller,
                    onPageChanged: (value) {
                      setState(() {
                        login_pressed = value == 0;
                        signup_pressed = value == 1;
                      });
                    },
                    children: [
                      LoginWidget(
                        formKey: loginKey,
                        emailController: _loginEmailController,
                        passwordController: _loginPasswordController,
                        pageController: _controller,
                      ),
                      SignUpWidget(
                        formKey: signupKey,
                        nameController: _nameController,
                        emailController: _signupEmailController,
                        passwordController: _signupPasswordController,
                        confirmPasswordController: _ConfirmPasswordController,
                        pageController: _controller,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
