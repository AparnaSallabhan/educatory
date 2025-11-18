import 'package:educatory/controller/auth_controller.dart';
import 'package:flutter/material.dart';
import 'package:pinput/pinput.dart';
import 'package:provider/provider.dart';

class VerificationCodeScreen extends StatelessWidget {
  const VerificationCodeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<AuthController>(
      builder: (context, authProvider, child) {
        return Scaffold(
          backgroundColor: Colors.white,
          body: GestureDetector(
            onTap: () {
              FocusManager.instance.primaryFocus!.unfocus();
            },
            child: SingleChildScrollView(
              child: SafeArea(
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 20,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Enter verification code',
                        style: TextStyle(
                          color: Color(0xff0F172A),
                          fontSize: 18,
                          fontWeight: FontWeight.w500,
                        ),
                      ),

                      SizedBox(height: 12),

                      Text(
                        'Enter the verification code sent to',
                        style: TextStyle(
                          color: Color(0xff475569),
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                        ),
                      ),

                      Text(
                        authProvider.emailController.text,
                        style: TextStyle(
                          color: Color(0xff9F54F8),
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                        ),
                      ),

                      SizedBox(height: 32),

                      Pinput(
                        length: 6,
                        controller: authProvider.pinController,
                        focusNode: authProvider.pinFocusNode,
                        defaultPinTheme: PinTheme(
                          height: 50,
                          width: 50,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(color: Color(0xffCBD5E1)),
                          ),
                        ),
                      ),

                      SizedBox(height: 20),

                      InkWell(
                        onTap: () {
                          authProvider.verifyOTP(context);
                        },
                        overlayColor: WidgetStatePropertyAll(
                          Colors.transparent,
                        ),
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

                      SizedBox(height: 20),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "Didn't recieve the code?",
                            style: TextStyle(
                              color: Color(0xff64748B),
                              fontSize: 14,
                              fontWeight: FontWeight.w400,
                            ),
                          ),

                          SizedBox(width: 2),

                          InkWell(
                            onTap: () {
                              authProvider.canResendOTP
                                  ? authProvider.requestOTP(context)
                                  : null;
                            },
                            overlayColor: WidgetStatePropertyAll(
                              Colors.transparent,
                            ),
                            child: Text(
                              'Resend',
                              style: TextStyle(
                                color: Color(0xff9F54F8),
                                fontSize: 14,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ),

                          SizedBox(width: 2),

                          Text(
                            "in ${authProvider.remainingSeconds} seconds",
                            style: TextStyle(
                              color: Color(0xff64748B),
                              fontSize: 14,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
