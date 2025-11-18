import 'package:educatory/controller/auth_controller.dart';
import 'package:educatory/view/login_with_email_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';

class EnterEmailScreen extends StatelessWidget {
  const EnterEmailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<AuthController>(
      builder: (context, authProvider, child) {
        return Scaffold(
          backgroundColor: Colors.white,
          appBar: AppBar(
            backgroundColor: Colors.white,
            leadingWidth: 100,
            leading: InkWell(
              // onTap: () {
              //   Navigator.pop(context);
              // },
              // overlayColor: WidgetStatePropertyAll(Colors.transparent),
              // child: Row(
              //   children: [
              //     SizedBox(width: 24),
              //     Icon(Icons.arrow_back_ios, size: 20),
              //     SizedBox(width: 10),
              //     Text(
              //       'Back',
              //       style: TextStyle(
              //         fontSize: 14,
              //         fontWeight: FontWeight.w400,
              //         color: Color(0xff0F172A),
              //       ),
              //     ),
              //   ],
              // ),
            ),
          ),

          body: GestureDetector(
            onTap: () {
              FocusManager.instance.primaryFocus!.unfocus();
            },
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 20,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Enter your email',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: Color(0xff0F172A),
                      ),
                    ),

                    SizedBox(height: 12),

                    Text(
                      'Enter your email to receive verification code.',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                        color: Color(0xff475569),
                      ),
                    ),

                    SizedBox(height: 40),

                    Text(
                      'Email',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: Color(0xff0F172A),
                      ),
                    ),

                    SizedBox(height: 6),

                    Form(
                      key: authProvider.emailFormkey,
                      child: TextFormField(
                        controller: authProvider.emailController,
                        validator: (value) {
                          if (value != null && value.contains('@')) {
                            return null;
                          } else {
                            return "Enter a valid email";
                          }
                        },
                        decoration: InputDecoration(
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15),
                            borderSide: BorderSide(
                              color: Color(0xffCBD5E1),
                              width: 1,
                            ),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15),
                            borderSide: BorderSide(
                              color: Color(0xffCBD5E1),
                              width: 1,
                            ),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15),
                            borderSide: BorderSide(
                              color: Color(0xffCBD5E1),
                              width: 1,
                            ),
                          ),
                          prefixIcon: Icon(
                            Icons.email_outlined,
                            color: Color(0xff64748B),
                          ),
                          hintText: 'Enter your email',
                          hintStyle: TextStyle(color: Color(0xff64748B)),
                        ),
                        cursorColor: Colors.black,
                      ),
                    ),

                    SizedBox(height: 20),

                    InkWell(
                      onTap: () {
                        if (authProvider.emailFormkey.currentState!
                            .validate()) {
                          authProvider.requestOTP(context);
                        }
                      },
                      overlayColor: WidgetStatePropertyAll(Colors.transparent),
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          color: Color(0xff8932EB),
                          boxShadow: [
                            BoxShadow(
                              offset: Offset(0, 2),
                              blurRadius: 4,
                              color: Colors.black45,
                            ),
                          ],
                        ),
                        foregroundDecoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              Colors.white.withAlpha(80),
                              Colors.white.withAlpha(0),
                            ],
                          ),
                        ),
                        padding: EdgeInsets.symmetric(vertical: 12),
                        alignment: Alignment.center,
                        child: authProvider.btnLoading
                            ? SizedBox(
                                height: 20,
                                width: 20,
                                child: CircularProgressIndicator(
                                  color: Colors.white,
                                ),
                              )
                            : Text(
                                'Continue',
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                  color: Colors.white,
                                ),
                              ),
                      ),
                    ),

                    SizedBox(height: 32),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'Already have an account?',
                          style: TextStyle(
                            color: Color(0xff64748B),
                            fontSize: 14,
                            fontWeight: FontWeight.w400,
                          ),
                        ),

                        SizedBox(width: 2),

                        InkWell(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => LoginWithEmailScreen(),
                              ),
                            );
                          },
                          overlayColor: WidgetStatePropertyAll(
                            Colors.transparent,
                          ),
                          child: Text(
                            'Login',
                            style: TextStyle(
                              color: Color(0xff9F54F8),
                              fontSize: 14,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ),
                      ],
                    ),

                    SizedBox(height: 32),

                    Row(
                      children: [
                        Expanded(
                          child: Divider(
                            thickness: 1,
                            color: Color(0xffCBD5E1),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 8),
                          child: Text(
                            'OR',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w400,
                              color: Color(0xff64748B),
                            ),
                          ),
                        ),
                        Expanded(
                          child: Divider(
                            thickness: 1,
                            color: Color(0xffCBD5E1),
                          ),
                        ),
                      ],
                    ),

                    SizedBox(height: 32),

                    InkWell(
                      onTap: () {},
                      overlayColor: WidgetStatePropertyAll(Colors.transparent),
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(
                            color: Color(0xffCBD5E1),
                            width: 1,
                          ),
                        ),
                        padding: EdgeInsets.symmetric(vertical: 12),
                        alignment: Alignment.center,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            SvgPicture.asset('assets/svg/Google.svg'),
                            SizedBox(width: 10),
                            Text(
                              'Continue with Google',
                              style: TextStyle(
                                color: Color(0xff64748B),
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
