import 'package:flutter/material.dart';
import 'package:simplify_flashcard/models/text_style.dart';
import 'home.dart';
import 'models/deck.dart';


class Card {
  String cardName;
  Color cardColor1;
  Color cardColor2;
  TextStyle textStyle;
  String question;
  String answer;

  Card({
    required this.cardName,
    required this.cardColor1,
    required this.cardColor2,
    required this.textStyle,
    required this.question,
    required this.answer,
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

  List<Card> newQuestion = [];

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
                    Column(
                      children: [
                        TextField(
                          controller: questionController,
                          decoration: InputDecoration(
                            hintText: "Enter question",
                            border: InputBorder.none,
                          ),
                        ),

                        Text(
                          newQuestion.isEmpty
                              ? "Question"
                              : newQuestion.last.question,
                          style: AppTextStyles.heading.copyWith(
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ],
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
                      TextButton(
                        onPressed: () {
                          if (questionController.text.trim().isEmpty) return;

                          setState(() {
                            newQuestion.add(
                              Card(
                                cardName: "Card ${newQuestion.length + 1}",
                                cardColor1: AppColors.cream,
                                cardColor2: AppColors.lavender,
                                textStyle: AppTextStyles.heading,
                                question: questionController.text.trim(),
                                answer: answerController.text.trim(),
                              ),
                            );

                            questionController.clear();
                            answerController.clear();
                          });
                        },
                        child: Text(
                          "Add",
                          style: AppTextStyles.heading,
                        ),
                      )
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