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
      appBar: AppBar(
        toolbarHeight: 30,
        backgroundColor: Color(0xFFF6C6A8),
        title: Row(
          children: [
          Text(
          "CozyCard | ",
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
            Text(
              "Before dreamland.",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 12
              ),
            ),
      ],),),
      body: Container(

        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: AlignmentGeometry.bottomCenter,
            end: AlignmentGeometry.topCenter,
            colors: [
            Color(0xFF2E293A),
            Color(0xFFD9CDE8),
            Color(0xFFF6C6A8),
          ],
            ),
          ),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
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
                      Color(0xFFFFF0E5),
                      Color(0xFFE9DCEB)
                    ],
                  ),
                ),
                padding: EdgeInsets.all(10),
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
                    Text(
                      "Ready to review your cards?",
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Container(
              padding: EdgeInsets.only(left: 10),
              child: Column(
                children: [
                  Text(
                    "Your Deck",
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),


            Row(
              children: [
                Column(
                  children: [
                    InkWell( onTap: (){},
                      child:
                    Container(
                      margin: EdgeInsets.only(left: 15),
                      height: 220,
                      width: 160,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(13),
                        gradient: LinearGradient(
                          begin: AlignmentGeometry.centerLeft,
                          end: AlignmentGeometry.centerRight,
                          colors: [
                            AppColors.cream,
                            AppColors.lavender,
                          ],
                        ),
                        border: Border.all(
                          color: AppColors.mauve,
                        )
                      ),
                    ),),
                  ],
                )
              ],
            )


          ],
        ),
      )

    );
  }
}

