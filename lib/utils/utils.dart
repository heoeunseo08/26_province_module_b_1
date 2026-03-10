import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../screen/moon_screen.dart';

AppFont font = AppFont();

class AppFont {
  String NotoSansKR = 'NotoSansKR';
  String NanumMyeongjo = 'NanumMyeongjo';
}

Utils utils = Utils();

class Utils {
  final cloudImage = Image.asset("assets/image/cloud.png", height: 140);
  late final TcloudImage = Transform(
    alignment: Alignment.center,
    transform: Matrix4.rotationY(math.pi),
    child: cloudImage,
  );

  void showMessage(BuildContext context, {required String message}) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(
      SnackBar(duration: Duration(milliseconds: 500), content: Text(message)),
    );
  }

  Widget graphicText(String text, BuildContext context) {
    return SizedBox(
      width: MediaQuery.of(context).size.width,
      height: 90,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Image.asset(
            "assets/image/graphic.png",
            scale: 14,
          ),
          Positioned(
            bottom: 0,
            right: 0,
            left: 0,
            child: Text(
              text,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontFamily: font.NanumMyeongjo,
                color: Colors.white,
                fontWeight: FontWeight.w800,
                fontSize: 20,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget topCloud() {
    return SizedBox(
      height: 180,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Positioned(
            left: 150,
            bottom: 20,
            child: RotatedBox(quarterTurns: 2, child: cloudImage),
          ),
          Positioned(
            right: 160,
            bottom: 40,
            child: RotatedBox(quarterTurns: 2, child: TcloudImage),
          ),
          Positioned(
            left: 220,
            top: -30,
            child: RotatedBox(quarterTurns: 2, child: TcloudImage),
          ),
          Positioned(
            right: 150,
            top: -70,
            child: RotatedBox(quarterTurns: 2, child: cloudImage),
          ),
          Positioned(
            left: 120,
            top: -80,
            child: RotatedBox(quarterTurns: 2, child: TcloudImage),
          ),
        ],
      ),
    );
  }

  Widget bottomCloud() {
    return SizedBox(
      height: 200,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Positioned(bottom: 50, left: 160, child: cloudImage),
          Positioned(bottom: 40, right: 200, child: TcloudImage),
          Positioned(bottom: 10, left: 230, child: cloudImage),
          Positioned(top: 75, right: 160, child: TcloudImage),
          Positioned(top: 100, left: 140, child: cloudImage),
        ],
      ),
    );
  }

  Widget currentMoonCount() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          Image.asset(
            "assets/image/moon.png",
            height: 30,
          ),
          ValueListenableBuilder(
            valueListenable: moonCount,
            builder: (context, value, child) {
              return Text(
                "${moonCount.value}",
                style: TextStyle(
                  fontFamily: font.NotoSansKR,
                  color: Colors.white,
                  fontWeight: FontWeight.w800,
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget logoImage() {
    return SizedBox(
      height: 100,
      child: Stack(
        alignment: Alignment.topCenter,
        children: [
          Image.asset("assets/image/Daily Tarot.png", scale: 7),
          Positioned(
            bottom: 0,
            child: Image.asset("assets/image/graphic.png", scale: 15),
          ),
        ],
      ),
    );
  }

  BoxShadow appShadow() {
    return BoxShadow(
      color: Color(0xfff4b794).withOpacity(0.1),
      blurRadius: 10,
      spreadRadius: 5,
      offset: Offset(0, 0),
    );
  }

  Widget cardSession({required String text, required Widget child}) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            text,
            style: TextStyle(
              fontFamily: font.NanumMyeongjo,
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.w800,
            ),
          ),
          SizedBox(height: 10),
          child,
        ],
      ),
    );
  }

  Widget cardTextSession() {
    return Column(
      spacing: 10,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            cardText(text: "소울 넘버", color: Color(0xffFFDD00)),
            cardText(text: "는 생년월일의 숫자를 모두 더해", color: Colors.white),
          ],
        ),
        cardText(text: "얻은 최종적인 한 자리 숫자로,", color: Colors.white),
        cardText(text: "당신의 핵심적인 에너지와 삶의 테마를 나타냅니다.", color: Colors.white),
        cardText(text: "이 소울 넘버에 해당하는", color: Colors.white),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            cardText(text: "메이저 아르카나 타로 카드가 바로", color: Colors.white),
            cardText(text: " 소울 카드", color: Color(0xffFFDD00)),
            cardText(text: "이며,", color: Colors.white),
          ],
        ),
        cardText(text: "이는 당신의 타고난 성격, 기질,", color: Colors.white),
        cardText(text: "그리고 삶의 목적을 상징합니다.", color: Colors.white),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            cardText(text: "즉, 소울 넘버는 당신의 ", color: Colors.white),
            cardText(text: "영혼의 번호", color: Color(0xffFFDD00)),
            cardText(text: "이고,", color: Colors.white),
          ],
        ),
        cardText(text: "소울 카드는 그 번호가 의미하는", color: Colors.white),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            cardText(text: "영혼의 본질", color: Color(0xffFFDD00)),
            cardText(text: "을 보여주는 상징인 셈입니다.", color: Colors.white),
          ],
        ),
      ],
    );
  }

  Widget cardText({required String text, required Color color}) {
    return Text(
      text,
      style: TextStyle(
        fontFamily: font.NotoSansKR,
        color: color,
        fontWeight: FontWeight.w600,
        fontSize: 14,
      ),
    );
  }
}

Moons moons = Moons();

class Moons {
  Widget smailMoons() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 6),
      child: Image.asset(
        "assets/image/moon.png",
        height: 50,
      ),
    );
  }

  Widget mediumMoons() {
    return Stack(
      alignment: Alignment.center,
      children: [
        Positioned(
          top: 2,
          right: 5,
          child: Image.asset("assets/image/moon.png", height: 30),
        ),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 6),
          child: Image.asset("assets/image/moon.png", height: 50),
        ),
      ],
    );
  }

  Widget bigMoons() {
    return Stack(
      alignment: Alignment.center,
      children: [
        Positioned(
          bottom: 10,
          right: 4,
          child: Image.asset("assets/image/moon.png", height: 14),
        ),
        Positioned(
          top: 2,
          right: 5,
          child: Image.asset("assets/image/moon.png", height: 30),
        ),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 6),
          child: Image.asset("assets/image/moon.png", height: 50),
        ),
      ],
    );
  }
}
