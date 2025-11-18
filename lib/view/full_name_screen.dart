import 'package:educatory/controller/auth_controller.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class FullNameScreen extends StatelessWidget {
  const FullNameScreen({super.key});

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
              onTap: () {
                Navigator.pop(context);
              },
              overlayColor: WidgetStatePropertyAll(Colors.transparent),
              child: Row(
                children: [
                  SizedBox(width: 24),
                  Icon(Icons.arrow_back_ios, size: 20),
                  SizedBox(width: 10),
                  Text(
                    'Back',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                      color: Color(0xff0F172A),
                    ),
                  ),
                ],
              ),
            ),
          ),

          body: GestureDetector(
            onTap: () {
              FocusManager.instance.primaryFocus!.unfocus();
            },
            child: SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 24, vertical: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "What's your name?",
                      style: TextStyle(
                        color: Color(0xff0F172A),
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                      ),
                    ),

                    SizedBox(height: 40),

                    Text(
                      'Full Name',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: Color(0xff0F172A),
                      ),
                    ),

                    SizedBox(height: 6),

                    Form(
                      key: authProvider.nameFormkey,
                      child: TextFormField(
                        controller: authProvider.nameController,
                        validator: (value) {
                          if (value != null) {
                            return null;
                          } else {
                            return "Enter a name";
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

                          hintText: 'Enter your name',
                          hintStyle: TextStyle(color: Color(0xff64748B)),
                        ),
                        cursorColor: Colors.black,
                      ),
                    ),

                    SizedBox(height: 20),

                    InkWell(
                      onTap: () {
                        if (authProvider.nameFormkey.currentState!.validate()) {
                          authProvider.addFullName(context);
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
