import 'package:educatory/model/course_model.dart';
import 'package:flutter/material.dart';

class CourseCard extends StatelessWidget {
  const CourseCard({super.key, required this.course});
  final Course course;
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        ClipRRect(
          borderRadius: BorderRadiusGeometry.circular(10),
          child: Image.network(
            course.image,
            height: 150,
            width: 145,
            fit: BoxFit.cover,
          ),
        ),

        SizedBox(width: 12),

        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                course.title,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: Color(0xff0F172A),
                ),
                textAlign: TextAlign.justify,
              ),

              SizedBox(height: 2),

              Text(
                '${course.author} · ${course.duration}',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w400,
                  color: Color(0xff334155),
                ),
              ),

              SizedBox(height: 6),

              Divider(color: Color(0xffE2E8F0)),

              SizedBox(height: 6),

              Row(
                children: [
                  Text(
                    course.price,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: Color(0xff0F172A),
                    ),
                  ),

                  SizedBox(width: 4),

                  Text(
                    course.originalPrice,
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w400,
                      color: Color(0xff64748B),
                    ),
                  ),

                  Spacer(),

                  Icon(Icons.star_rate_rounded, color: Color(0xffFB923C)),
                  SizedBox(width: 5),

                  Text(
                    '${course.rating} (${course.reviews})',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w400,
                      color: Color(0xff0F172A),
                    ),
                  ),
                ],
              ),

              SizedBox(height: 8),

              Container(
                padding: EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(
                  color: Color(0xffE7D5FF),
                  borderRadius: BorderRadius.circular(5),
                ),
                child: Text(
                  course.tag,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w400,
                    color: Color(0xff1E293B),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
