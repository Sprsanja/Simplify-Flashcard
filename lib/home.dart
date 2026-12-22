import 'package:flutter/material.dart';


class AppColors {
  static const deepPlum = Color(0xFF1F1B26);
  static const mauveGray = Color(0xFF2E293A);

  static const milkyLavender = Color(0xFFF5EAF2);
  static const softLavender = Color(0xFFE8DDF2);
  static const dustyLavender = Color(0xFFB4A7D6);

  static const softPeach = Color(0xFFFFB27A);
  static const warmCream = Color(0xFFFFE7D6);
  static const sageGreen = Color(0xFFA7C7A0);
}

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  @override
  Widget build(BuildContext context) {



    return Scaffold(

      appBar: AppBar(
        toolbarHeight: 60,
        backgroundColor: Color(0xFFFFB27A),
        title: Text(
          "CozyCard",
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: Container(

        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: AlignmentGeometry.bottomCenter,
            end: AlignmentGeometry.topCenter,
            colors: [
            Color(0xFF1F1B26),
            Color(0xFFFFB27A),
          ],
            ),
          ),

        child: Column(
          children: [
            InkWell(
              onTap: (){},
              child: Container(
                margin: EdgeInsets.all(15),
                height: 130,
                width: 400,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                      color: Color(0xFFB4A7D6).withValues(alpha: 1)
                  ),
                  color: Color(0xFFFFB27A),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.15),
                      blurRadius: 18,
                      offset: const Offset(0, 8),
                    ),
                  ],
                  gradient: LinearGradient(
                    begin: AlignmentGeometry.topLeft,
                    end: AlignmentGeometry.bottomRight,
                    colors: [
                      Color(0xFFFFB27A),
                      Color(0xFFB4A7D6)
                    ],
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Hello, Sanja",
                      style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 22
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      )

    );
  }
}

