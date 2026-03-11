import 'package:daily_tarot_module_b/model/card_model.dart';
import 'package:daily_tarot_module_b/screen/home_screen.dart';
import 'package:flutter/material.dart';

import '../../utils/utils.dart' show font;

class DetailScreen extends StatefulWidget {
  const DetailScreen({super.key, required this.cards, required this.brith});

  final CardModel cards;
  final DateTime brith;

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              children: [
                SizedBox(height: 70),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Hero(
                      tag: "tarot_${widget.cards.number}",
                      child: ClipRRect(
                        borderRadius: BorderRadiusGeometry.circular(15),
                        child: Image.asset(
                          "assets/image/tarot_cards/${widget.cards.image}",
                          height: 150,
                        ),
                      ),
                    ),
                    SizedBox(width: 20),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(
                          height: 70,
                          width: 150,
                          child: Stack(
                            alignment: AlignmentGeometry.topLeft,
                            children: [
                              Positioned(
                                top: 0,
                                left: -10,
                                child: Image.asset(
                                  "assets/image/graphic.png",
                                  height: 60,
                                ),
                              ),
                              Positioned(
                                bottom: 0,
                                child: Text(
                                  "${widget.brith.year}년 ${widget.brith.month}월 ${widget.brith.day}일생,",
                                  style: TextStyle(
                                    fontFamily: font.NanumMyeongjo,
                                    color: Colors.white,
                                    fontWeight: FontWeight.w800,
                                    fontSize: 16,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: 26),
                        Text(
                          "당신의 소울카드는",
                          style: TextStyle(
                            fontFamily: font.NanumMyeongjo,
                            color: Colors.white,
                            fontSize: 14,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                        SizedBox(height: 10),
                        Text(
                          "${widget.cards.number}번 ${widget.cards.name}입니다.",
                          style: TextStyle(
                            fontFamily: font.NanumMyeongjo,
                            color: Colors.white,
                            fontSize: 14,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                SizedBox(height: 40),
                Text(
                  widget.cards.storytelling,
                  style: TextStyle(color: Colors.white),
                ),
                SizedBox(height: 40),
              ],
            ),
            Container(
              margin: EdgeInsets.only(bottom: 30),
              child: IconButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => HomeScreen(),
                    ),
                  );
                },
                icon: Icon(
                  Icons.cancel_outlined,
                  size: 60,
                  color: Colors.white,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
