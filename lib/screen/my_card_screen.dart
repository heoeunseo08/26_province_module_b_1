import 'dart:math';

import 'package:daily_tarot_module_b/controller/card_controller.dart';
import 'package:daily_tarot_module_b/model/card_model.dart';
import 'package:daily_tarot_module_b/screen/card/detail_screen.dart';
import 'package:daily_tarot_module_b/utils/utils.dart';
import 'package:flutter/material.dart';

class MyCardScreen extends StatefulWidget {
  const MyCardScreen({super.key, required this.number, required this.birth});

  final int number;
  final DateTime birth;

  @override
  State<MyCardScreen> createState() => _MyCardScreenState();
}

class _MyCardScreenState extends State<MyCardScreen> {
  CardModel? cards;

  @override
  void initState() {
    super.initState();
    loadCards();
  }

  void loadCards() async {
    cards = await cardController.loadCard(widget.number);
    setState(() {});

    Future.delayed(
      Duration(seconds: 3),
      () {
        Navigator.push(
          context,
          PageRouteBuilder(
            transitionDuration: Duration(seconds: 2),
            pageBuilder: (context, animation, secondaryAnimation) =>
                DetailScreen(cards: cards!, brith: widget.birth),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Column(
        children: [
          SizedBox(height: 60),
          utils.graphicText("${cards!.number}번 ${cards!.name}", context),
          SizedBox(height: 120),
          ClipRRect(
            borderRadius: BorderRadiusGeometry.circular(10),
            child: Hero(
              tag: "tarot_${cards!.number}",
              flightShuttleBuilder:
                  (
                    flightContext,
                    animation,
                    flightDirection,
                    fromHeroContext,
                    toHeroContext,
                  ) {
                    final Hero toHero = toHeroContext.widget as Hero;

                    return AnimatedBuilder(
                      animation: animation,
                      child: toHero.child,
                      builder: (context, child) {
                        final angle = animation.value * pi * 2;
                        final matrix = Matrix4.rotationY(angle);

                        return Transform(
                          alignment: Alignment.center,
                          transform: matrix,
                          child: child,
                        );
                      },
                    );
                  },
              child: ClipRRect(
                borderRadius: BorderRadiusGeometry.circular(15),
                child: Image.asset(
                  "assets/image/tarot_cards/${cards!.image}",
                  height: 300,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
