import 'package:educatory/controller/auth_controller.dart';
import 'package:educatory/view/congrats_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<AuthController>(
      builder: (context, authProvider, child) {
        Future.microtask(() {
          authProvider.fetchUser(context);
        });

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
              child: authProvider.isLoading
                  ? Center(
                      child: CircularProgressIndicator(
                        color: Color(0xff8932EB),
                      ),
                    )
                  : Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 24,
                        vertical: 20,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Your Profile',
                            style: TextStyle(
                              color: Color(0xff0F172A),
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                            ),
                          ),

                          SizedBox(height: 12),

                          Text(
                            'If needed you can change the details by clicking on them',
                            style: TextStyle(
                              color: Color(0xff475569),
                              fontSize: 14,
                              fontWeight: FontWeight.w400,
                            ),
                          ),

                          SizedBox(height: 40),

                          Text(
                            'Profile Picture',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                              color: Color(0xff0F172A),
                            ),
                          ),

                          SizedBox(height: 12),

                          InkWell(
                            onTap: () async {
                              await authProvider.pickProfileImage();

                              if (authProvider.selectedImage != null) {
                                authProvider.addProfilePicture(context);
                              }
                            },
                            overlayColor: WidgetStatePropertyAll(
                              Colors.transparent,
                            ),
                            child: Container(
                              height: 100,
                              width: 100,
                              padding: EdgeInsets.all(25),
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                image: DecorationImage(
                                  image: authProvider.selectedImage != null
                                      ? FileImage(authProvider.selectedImage!)
                                      : (authProvider
                                                .userData
                                                ?.picture
                                                .isNotEmpty ??
                                            false)
                                      ? NetworkImage(
                                          authProvider.userData!.picture,
                                        )
                                      : AssetImage(
                                              'assets/images/profile_bg.png',
                                            )
                                            as ImageProvider,
                                ),
                              ),
                              child:
                                  authProvider.selectedImage == null &&
                                      (authProvider.userData?.picture.isEmpty ??
                                          true)
                                  ? SvgPicture.asset('assets/svg/camera.svg')
                                  : SizedBox(),
                            ),
                          ),

                          SizedBox(height: 12),

                          Text(
                            'Full Name',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                              color: Color(0xff0F172A),
                            ),
                          ),

                          SizedBox(height: 6),

                          TextFormField(
                            controller: authProvider.nameController,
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

                          SizedBox(height: 12),

                          Text(
                            'Mail Id',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                              color: Color(0xff0F172A),
                            ),
                          ),

                          SizedBox(height: 6),

                          TextFormField(
                            controller: authProvider.emailController,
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

                              hintText: 'Enter your mail',
                              hintStyle: TextStyle(color: Color(0xff64748B)),
                            ),
                            cursorColor: Colors.black,
                          ),

                          SizedBox(height: 20),

                          InkWell(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => CongratsScreen(),
                                ),
                              );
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
                              child: Text(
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
