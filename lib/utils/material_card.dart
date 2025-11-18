import 'package:educatory/model/material_model.dart';
import 'package:flutter/material.dart';

class MaterialCard extends StatelessWidget {
  const MaterialCard({super.key, required this.material});

  final MaterialModel material;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          height: 150,
          width: 145,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            image: DecorationImage(
              image: NetworkImage(material.image),
              fit: BoxFit.cover,
            ),
            border: Border.all(color: Color(0xffE2E8F0), width: 1),
          ),
        ),

        SizedBox(width: 12),

        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                material.title,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: Color(0xff0F172A),
                ),
                textAlign: TextAlign.justify,
              ),

              SizedBox(height: 2),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'by ${material.brand}',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w400,
                      color: Color(0xff334155),
                    ),
                  ),

                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 16, vertical: 2),
                    decoration: BoxDecoration(
                      color: Color(0xffE7D5FF),
                      borderRadius: BorderRadius.circular(5),
                    ),
                    child: Text(
                      'Add',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w400,
                        color: Color(0xff1E293B),
                      ),
                    ),
                  ),
                ],
              ),

              SizedBox(height: 6),

              Divider(color: Color(0xffE2E8F0)),

              SizedBox(height: 6),

              Row(
                children: [
                  Text(
                    material.price,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: Color(0xff0F172A),
                    ),
                  ),

                  SizedBox(width: 4),

                  Text(
                    material.originalPrice,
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
                    '${material.rating} (${material.reviews})',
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
                  material.tag,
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
