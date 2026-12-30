import 'package:flutter/material.dart';
import 'package:simplify_flashcard/models/text_style.dart';
import 'home.dart';
import 'models/deck.dart';


class Card {
  String cardName;
  Color cardColor1;
  Color cardColor2;
  TextStyle textStyle;

  Card({
    required this.cardName,
    required this.cardColor1,
    required this.cardColor2,
    required this.textStyle,
  });
}

class FlashCardPage extends StatefulWidget {
  final Deck deck;

  const FlashCardPage({
    super.key,
    required this.deck,
  });

  @override
  State<FlashCardPage> createState() => _FlashCardPageState();
}

class _FlashCardPageState extends State<FlashCardPage> {

  final questionController = TextEditingController();
  final answerController = TextEditingController();



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.backgroundTop,
        title: Text(widget.deck.deckName,
          style: AppTextStyles.heading,
        ),
      ),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: AlignmentGeometry.topCenter,
            end: AlignmentGeometry.bottomCenter,
            colors: [
              AppColors.backgroundTop,
              AppColors.backgroundMiddle,
            ]
          )
        ),
        child: Column(
          children: [
            Padding(padding: EdgeInsetsGeometry.only(left: 30, right: 30, top: 40, bottom: 2,),
              child: Container(
                width: 330,
                height: 550,
                decoration:
                BoxDecoration(
                  borderRadius: BorderRadiusGeometry.circular(12),
                    gradient: LinearGradient(
                        begin: AlignmentGeometry.topCenter,
                        end: AlignmentGeometry.bottomCenter,
                        colors: [
                          AppColors.cream,
                          AppColors.lavender,
                        ]
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.4),
                        offset: Offset(0, 6),
                        blurRadius: 10,
                      )
                    ]
                ),
                child: Column(
                  children: [
                    TextField(
                      controller: questionController,
                      decoration: InputDecoration(
                        hintText: "Question",
                      ),
                    )
                  ],

                ),


              ),
            ),
            Column(
              children: [
                Padding(padding: EdgeInsetsGeometry.only(left: 30, right: 30, top: 2, bottom: 2),
                child: Container(
                  width: 330,
                  height: 60,
                  decoration: BoxDecoration(
                    boxShadow: [BoxShadow(
                      color:Colors.black.withValues(alpha: 0.4),
                      offset: Offset(0,6),
                      blurRadius: 6
                    )],
                    borderRadius: BorderRadiusGeometry.circular(12),
                      gradient: LinearGradient(
                          begin: AlignmentGeometry.topCenter,
                          end: AlignmentGeometry.bottomCenter,
                          colors: [
                            AppColors.cream,
                            AppColors.lavender,
                          ]
                      ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      TextButton(onPressed: (){},
                      child: Text(
                        "Delete",
                        style: AppTextStyles.heading,
                      ),),
                      TextButton(onPressed: (){},
                        child: Text(
                          "Study",
                          style: AppTextStyles.heading,
                        ),),
                      TextButton(onPressed: (){},
                        child: Text(
                          "Add",
                          style: AppTextStyles.heading,
                        ),)
                    ],
                  ),
                )),

              ],
            )
          ],
        )
        ),
    );
  }
}