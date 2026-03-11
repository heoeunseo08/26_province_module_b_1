import 'dart:developer';

import 'package:daily_tarot_module_b/controller/home_controller.dart';
import 'package:daily_tarot_module_b/screen/my_card_screen.dart';
import 'package:daily_tarot_module_b/screen/moon_screen.dart';
import 'package:daily_tarot_module_b/utils/b_scaffold.dart';
import 'package:daily_tarot_module_b/utils/date_popup.dart';
import 'package:daily_tarot_module_b/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class CardScreen extends StatefulWidget {
  const CardScreen({super.key});

  @override
  State<CardScreen> createState() => _CardScreenState();
}

class _CardScreenState extends State<CardScreen> {
  DateTime? _selectDate;

  int number() {
    int num = _selectDate!.year + _selectDate!.month + _selectDate!.day;

    while (num >= 10) {
      int temp = 0;
      while (num > 0) {
        temp += num % 10;
        num ~/= 10;
      }
      num = temp;
    }
    return num;
  }

  @override
  Widget build(BuildContext context) {
    return BScaffold(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(height: 40),
          utils.graphicText("나의 생일로 알아보는 소울카드", context),
          SizedBox(height: 30),
          utils.cardTextSession(),
          SizedBox(height: 40),
          _selectBirthDate(),
          SizedBox(height: 40),
          _findCardButton(),
          SizedBox(height: 10),
          Text(
            "소울카드에 사용되는 정보는\n카드 조합 용도외에 사용되지 않습니다.",
            textAlign: TextAlign.center,
            style: TextStyle(
              fontFamily: font.NotoSansKR,
              color: Colors.white38,
              fontSize: 10,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _selectBirthDate() {
    return GestureDetector(
      onTap: () async {
        final result = await showDialog<DateTime>(
          context: context,
          builder: (context) => DatePopup(),
        );
        if (result != null) {
          setState(() {
            _selectDate = result;
            log("$_selectDate");
          });
        }
      },
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: 80),
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 14),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.white),
          borderRadius: BorderRadius.circular(99),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              _selectDate == null
                  ? "생년월일을 선택해주세요"
                  : "${_selectDate!.year}년 ${_selectDate!.month}월 ${_selectDate!.day}일",
              style: TextStyle(
                fontFamily: font.NotoSansKR,
                color: Colors.white60,
                fontSize: 15,
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(width: 10),
            RotatedBox(
              quarterTurns: 2,
              child: SvgPicture.asset(
                "assets/icon/arrow_back.svg",
                height: 20,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _findCardButton() {
    return GestureDetector(
      onTap: () {
        if (_selectDate == null) {
          utils.showMessage(context, message: "생년월일을 먼저 선택해주세요");
          return;
        }
        if (moonCount.value < 10) {
          utils.showMessage(context, message: "보유하신 달의 개수가 부족합니다");
          return;
        }
        setState(() {
          moonCount.value -= 10;
          homeController.setMoons();
        });
        int sum = number();
        Navigator.of(
          context,
        ).push(
          MaterialPageRoute(
            builder: (context) => MyCardScreen(
              number: sum,
              birth: _selectDate!,
            ),
          ),
        );

        log("${moonCount.value}");
      },
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 10, horizontal: 30),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(99),
          boxShadow: [
            BoxShadow(
              color: Color(0xfff4b794).withOpacity(0.1),
              blurRadius: 10,
              spreadRadius: 5,
              offset: Offset(0, 5),
            ),
          ],
          gradient: LinearGradient(
            begin: AlignmentGeometry.topLeft,
            end: AlignmentGeometry.bottomRight,

            colors: [
              Color(0xff81637A),
              Color(0xff3E1764),
              Color(0xff3C1463),
            ],
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset(
              "assets/image/moon.png",
              height: 36,
            ),
            SizedBox(width: 4),
            Text(
              "달 10개로 소울카드 찾기",
              style: TextStyle(
                fontFamily: font.NanumMyeongjo,
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
