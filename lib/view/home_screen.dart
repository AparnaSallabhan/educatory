import 'package:educatory/controller/home_screen_controller.dart';
import 'package:educatory/utils/common_functions.dart';
import 'package:educatory/utils/course_card.dart';
import 'package:educatory/utils/material_card.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => HomeScreenController(),
      builder: (context, child) {
        Future.microtask(() {
          Provider.of<HomeScreenController>(context, listen: false).loadData();
        });
        return Consumer<HomeScreenController>(
          builder: (context, homeScreenProvider, child) {
            return Scaffold(
              backgroundColor: Colors.white,
              appBar: AppBar(
                backgroundColor: Colors.white,
                forceMaterialTransparency: true,
                leading: Padding(
                  padding: const EdgeInsets.only(left: 10),
                  child: Icon(Icons.menu, color: Color(0xff0F172A)),
                ),
                actions: [
                  Container(
                    padding: EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: Color(0xffCBD5E1)),
                    ),
                    child: Icon(
                      Icons.notifications_outlined,
                      color: Color(0xff0F172A),
                    ),
                  ),

                  SizedBox(width: 8),

                  Container(
                    padding: EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: Color(0xffCBD5E1)),
                    ),
                    child: Icon(
                      Icons.shopping_cart_outlined,
                      color: Color(0xff0F172A),
                    ),
                  ),

                  SizedBox(width: 24),
                ],
              ),

              body: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 24),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Subject Tutoring',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                              color: Color(0xff0F172A),
                            ),
                          ),

                          InkWell(
                            onTap: () {},
                            overlayColor: WidgetStatePropertyAll(
                              Colors.transparent,
                            ),
                            child: Row(
                              children: [
                                Text(
                                  'All Subjects',
                                  style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w500,
                                    color: Color(0xff9F54F8),
                                  ),
                                ),
                                SizedBox(width: 4),
                                Icon(
                                  Icons.arrow_forward_ios,
                                  color: Color(0xff9F54F8),
                                  size: 20,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),

                    SizedBox(height: 12),

                    SizedBox(
                      height: 90,
                      child: ListView.separated(
                        scrollDirection: Axis.horizontal,
                        padding: EdgeInsets.symmetric(horizontal: 24),
                        itemBuilder: (context, index) {
                          final subject = homeScreenProvider.subjects[index];

                          return Container(
                            width: 160,
                            padding: EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 8,
                            ),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(15),
                              gradient: LinearGradient(
                                begin: Alignment.topCenter,
                                end: Alignment.bottomCenter,
                                colors: [
                                  CommonFunctions.hexToColor(subject.mainColor),
                                  CommonFunctions.hexToColor(
                                    subject.gradientColor,
                                  ),
                                ],
                              ),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Image.network(
                                  subject.icon,
                                  fit: BoxFit.cover,
                                  height: 35,
                                  width: 35,
                                  errorBuilder: (context, error, stackTrace) {
                                    return Image.asset(
                                      'assets/images/no_image.jpg',
                                      width: 35,
                                      height: 35,
                                      fit: BoxFit.cover,
                                    );
                                  },
                                ),

                                SizedBox(height: 12),

                                Text(
                                  subject.subject,
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.white,
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                        separatorBuilder: (context, index) =>
                            SizedBox(width: 8),
                        itemCount: homeScreenProvider.subjects.length,
                      ),
                    ),

                    SizedBox(height: 20),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 24),
                      child: Image.network(homeScreenProvider.bannerImage),
                    ),

                    SizedBox(height: 20),

                    Padding(
                      padding: const EdgeInsets.only(left: 24),
                      child: Text(
                        'All Courses',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: Color(0xff0F172A),
                        ),
                      ),
                    ),

                    SizedBox(height: 12),

                    // all courses
                    ListView.separated(
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      padding: EdgeInsets.symmetric(horizontal: 24),
                      itemBuilder: (context, index) {
                        final course = homeScreenProvider.courses[index];

                        return CourseCard(course: course);
                      },
                      separatorBuilder: (context, index) =>
                          SizedBox(height: 16),
                      itemCount: homeScreenProvider.courses.length,
                    ),

                    SizedBox(height: 20),

                    Padding(
                      padding: const EdgeInsets.only(left: 24),
                      child: Text(
                        'Buy Materials',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: Color(0xff0F172A),
                        ),
                      ),
                    ),

                    SizedBox(height: 12),

                    // materials
                    ListView.separated(
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      padding: EdgeInsets.symmetric(horizontal: 24),
                      itemBuilder: (context, index) {
                        final material = homeScreenProvider.materials[index];
                        return MaterialCard(material: material);
                      },
                      separatorBuilder: (context, index) =>
                          SizedBox(height: 16),
                      itemCount: homeScreenProvider.materials.length,
                    ),

                    SizedBox(height: 40),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }
}
