import 'package:flutter/material.dart';
import 'dart:ui';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF0D1117),
      appBar: AppBar(
        backgroundColor: Color(0xFF0D1117),
        toolbarHeight: 60,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Japanese study',
                  style: TextStyle(
                    backgroundColor: Color(0xFF0D1117),
                    fontSize: 25,
                    fontWeight: FontWeight(750),
                    color: Color(0xFFFFFFFF),
                  ),
                ),
                SizedBox(height: 4,),
                Text(
                  'Kanji and Vocab',
                  style: TextStyle(
                    backgroundColor: Color(0xFF0D1117),
                    color: Color(0xFFB9C5D8)

                  ),
                )

              ],
            )
          ],
        ),
      ),
);}}