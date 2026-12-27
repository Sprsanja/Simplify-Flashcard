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
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.deck.deckName),
      ),
      body: const Center(
        child: Text("Testing"),
      ),
    );
  }
}