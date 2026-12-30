import 'package:flutter/material.dart';
import 'flashcard.dart';

class Deck {
  String deckName;
  Color deckColor1;
  Color deckColor2;
  TextStyle textStyle;

  List<Card> cards = [];

  Deck({
    required this.deckName,
    required this.deckColor1,
    required this.deckColor2,
    required this.textStyle,
    required this.cards,
  });
}
