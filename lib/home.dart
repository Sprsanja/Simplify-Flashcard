import 'package:flutter/material.dart';

class AppColors {
  static const peach = Color(0xFFFFB27A);
  static const cream = Color(0xFFFFE7D6);

  static const mauve = Color(0xFF2E293A);
  static const plum = Color(0xFF1F1B26);

  static const sage = Color(0xFFA7C7A0);
  static const lavender = Color(0xFFB4A7D6);

  // Softer surfaces for cozy containers
  static const surface = Color(0xFF393345);
  static const lightSurface = Color(0xFF494253);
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
      backgroundColor: Color(0xFFFFE7D6),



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

      body: Column(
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
          )
        ],
      ),



    );
  }
}

