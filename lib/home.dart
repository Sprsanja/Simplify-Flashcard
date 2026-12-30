import 'package:flutter/material.dart';
import 'package:simplify_flashcard/card.dart';
import 'models/deck.dart';
import 'models/text_style.dart';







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


  List<Deck> decks = [];

  void addDeck(String deckName) {
    Deck newDeck = Deck(
      deckName: deckName,
      deckColor1: AppColors.lavender,
      deckColor2: AppColors.cream,
      textStyle: AppTextStyles.heading,
      cards: [],
    );

    setState(() {
      decks.add(newDeck);
    });
  }

  TextEditingController deckNameController = TextEditingController();


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: false,
      appBar: AppBar(
        toolbarHeight: 50,
        backgroundColor: AppColors.backgroundTop,
        title: Row(
          children: [
            Text(
              "Cozy Card",
              style: AppTextStyles.heading,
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
              AppColors.backgroundMiddle,
              AppColors.backgroundTop,
            ]
          ),
        ),
        child: Column(
          children: [
            Container(
              margin: EdgeInsets.all(15),
              height: 180,
              width: double.infinity,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                gradient: LinearGradient(
                  begin: AlignmentGeometry.bottomCenter,
                  end: AlignmentGeometry.topCenter,
                  colors: [
                    AppColors.lavender,
                    AppColors.cream,

                  ],
                ),
                boxShadow: [
                  BoxShadow(
                  color: Colors.black.withValues(alpha: 0.25),
                  blurRadius: 6,
                  offset: Offset(0, 8)
                ),
                ]
              ),
              child: Column(
                children: [
                  Padding(
                    padding: EdgeInsetsGeometry.only(left: 12, top: 12),
                    child:
                    Row(
                      children: [
                        const Text(
                          "Get cozy and ready to learn",
                          style: AppTextStyles.heading,
                        ),
                      ],
                    ),
                  ),
                  Padding(padding: EdgeInsetsGeometry.only(left: 12),
                    child: Row(children: [
                      const Text(
                        "Learn a little before you drift away",
                        style: AppTextStyles.secondary,
                      )
                    ],),
                  ),

                ],
              ),
    ),
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              
              Padding(
                padding: EdgeInsetsGeometry.only(left: 12),
                child: Text(
                  "Your Decks: ",
                  style: AppTextStyles.heading,
                ),

              ),
              Spacer(),
              Padding(padding: EdgeInsetsGeometry.only(right: 15),
              child: TextButton(onPressed: (){

                showDialog(context: context, builder: (context) {
                  return AlertDialog(
                    title: Text(
                      "Create Deck",
                    ),
                    content: TextField(controller: deckNameController,
                    decoration: InputDecoration(
                      hintText: "Enter Deck Name",
                    ),
                    ),

                    actions: [
                      TextButton(onPressed: (){
                        setState(() {
                        });
                        Navigator.pop(context);
                        deckNameController.clear();
                      },
                      child: Text("Cancel",
                      style: AppTextStyles.body,
                      ),
                      ),
                      TextButton(onPressed: (){
                        addDeck(deckNameController.text);
                        Navigator.pop(context);
                        deckNameController.clear();
                      },
                      child: Text("Create",
                      style: AppTextStyles.body,
                      ),
                      )
                    ],
                  );
                });

              },
                style: TextButton.styleFrom(
                  elevation: 5,
                  shadowColor: Colors.black,
                  padding: EdgeInsets.all(12),
                  backgroundColor: AppColors.lavender,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadiusGeometry.circular(12),
                  )
                ),
                child: Text(
                  "Add Deck",
                  style: AppTextStyles.body,
                ),
              ),
              )

            ],
          ),






            Expanded(
              child: GridView.builder(
                padding: EdgeInsets.all(15),
                itemCount: decks.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 1.0,
                ),
                itemBuilder: (context, index) {
                  Deck deck = decks[index];

                  return InkWell(
                    onTap: (){
                      Navigator.push(context, MaterialPageRoute(builder: ((context) => FlashCardPage(deck: deck))));
                    },
                    child: Container(
                      padding: EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        gradient: LinearGradient(
                          begin: Alignment.bottomCenter,
                          end: Alignment.topCenter,
                          colors: [
                            deck.deckColor1,
                            deck.deckColor2,
                          ],
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.2),
                            offset: Offset(2, 2),
                            blurRadius: 8
                          )
                        ]
                      ),
                      child: Text(
                        deck.deckName,
                        style: deck.textStyle,
                      ),
                    ),
                  );
                },
              ),
            )



          ],

    )
      )


    );
  }
}
