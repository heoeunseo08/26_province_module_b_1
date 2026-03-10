import 'dart:convert';

import 'package:daily_tarot_module_b/model/card_model.dart';
import 'package:daily_tarot_module_b/screen/moon_screen.dart';
import 'package:daily_tarot_module_b/utils/utils.dart';
import 'package:flutter/services.dart';
import 'package:flutter/src/widgets/framework.dart';

class CardController {
  Future<List<CardModel>> loadCard() async {
    final String jsonString = await rootBundle.loadString(
      "assets/data/soul_cards_data.json",
    );

    final List data = jsonDecode(jsonString);

    return data.map((e) => CardModel.fromJson(e)).toList();
  }

  void useMoon(BuildContext context) {
    bool isPay = moonCount.value > 10;
    if (isPay) {
      moonCount.value - 10;
    } else {
      utils.showMessage(context, message: "보유하신 달의 개수가 부족합니다.");
    }
  }
}
