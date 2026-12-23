import 'package:flutter/material.dart';
import 'models/deck.dart';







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

  void addDeck(String deckName){
    Deck newDeck = Deck();
    newDeck.deckName = deckName;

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
    ),
          Row(
            children: [
              Text(
                "",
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
                  "Add Card",
                  style: TextStyle(
                  ),
                ),
              ),
              )

            ],
          )

          ],

    )
      )


    );
  }
}
