import 'package:flutter/material.dart';







class AppColors {
  // Background
  static const backgroundTop = Color(0xFFF6C6A8);
  static const backgroundMiddle = Color(0xFFD9CDE8);
  static const backgroundBottom = Color(0xFF2E293A);

  // Surfaces
  static const cream = Color(0xFFFFF0E5);
  static const lavender = Color(0xFFE9DCEB);
  static const mauve = Color(0xFFC8BFCF);

  // Accents
  static const peach = Color(0xFFF6C6A8);
  static const sage = Color(0xFFC7D9C0);

  // Text
  static const primaryText = Color(0xFF453B52);
  static const secondaryText = Color(0xFF827789);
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
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: AppColors.backgroundTop,
        title: Row(
          children: [
            Text(
              "Cozy Card",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 22,
              ),
            ),

          ],
        ),

      ),

      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: AlignmentGeometry.bottomCenter,
            end: AlignmentGeometry.topCenter,
            colors: [
              AppColors.backgroundBottom,
              AppColors.backgroundMiddle,
              AppColors.backgroundTop,
            ]
          ),
        ),
        child: Column(
          children: [

          ],
        ),
      ),


    );
  }
}
