import 'package:educatory/view/home_screen.dart';
import 'package:flutter/material.dart';

class CongratsScreen extends StatelessWidget {
  const CongratsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Stack(
            children: [
              Image.asset('assets/images/Confetti.png'),
              Positioned(
                bottom: 0,
                left: MediaQuery.of(context).size.width / 2 - 100,
                right: MediaQuery.of(context).size.width / 2 - 100,
                child: CircleAvatar(
                  backgroundColor: Color(0xff27AE60),
                  radius: 50,
                  child: Icon(Icons.check, color: Colors.white, size: 60),
                ),
              ),
            ],
          ),

          SizedBox(height: 50),

          Text(
            'Congrats!',
            style: TextStyle(
              color: Color(0xff0F172A),
              fontSize: 18,
              fontWeight: FontWeight.w700,
            ),
          ),

          SizedBox(height: 12),

          Text(
            'You have signed up successfully. Go to home & start exploring courses',
            style: TextStyle(
              color: Color(0xff475569),
              fontSize: 14,
              fontWeight: FontWeight.w400,
            ),
            textAlign: TextAlign.center,
          ),

          SizedBox(height: 90),

          InkWell(
            onTap: () {
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (context) => HomeScreen()),
                (route) => false,
              );
            },
            overlayColor: WidgetStatePropertyAll(Colors.transparent),
            child: Container(
              margin: EdgeInsets.symmetric(horizontal: 24),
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
                'Go to Home',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: Colors.white,
                ),
              ),
            ),
          ),

          SizedBox(height: 50),
        ],
      ),
    );
  }
}
