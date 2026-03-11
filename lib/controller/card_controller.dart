import 'dart:convert';

import 'package:daily_tarot_module_b/model/card_model.dart';
import 'package:daily_tarot_module_b/screen/moon_screen.dart';
import 'package:daily_tarot_module_b/utils/utils.dart';
import 'package:flutter/services.dart';
import 'package:flutter/src/widgets/framework.dart';

CardController cardController = CardController();

class CardController {
  Future<CardModel> loadCard(int number) async {
    final String jsonString = await rootBundle.loadString(
      "assets/data/soul_cards_data.json",
    );

    final List data = jsonDecode(jsonString);

    final cards = data.map((e) => CardModel.fromJson(e)).toList();

    return cards.firstWhere((element) => element.number == number);
  }
}
