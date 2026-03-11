import 'package:daily_tarot_module_b/controller/home_controller.dart';
import 'package:daily_tarot_module_b/screen/card/card_screen.dart';
import 'package:daily_tarot_module_b/screen/moon_screen.dart';
import 'package:daily_tarot_module_b/utils/base_scaffold.dart';
import 'package:daily_tarot_module_b/utils/utils.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    homeController.loadMoons();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: BaseScaffold(
        child: Stack(
          alignment: Alignment.center,
          children: [
            Positioned(top: 0, right: 0, left: 0, child: utils.topCloud()),
            Positioned(
              bottom: 0,
              right: 0,
              left: 0,
              child: utils.bottomCloud(),
            ),
            SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  GestureDetector(
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (context) => MoonScreen(),
                        ),
                      );
                    },
                    child: utils.currentMoonCount(),
                  ),
                  utils.logoImage(),
                  _soulCard(),
                  SizedBox(height: 20),
                  _dailyTarotList(),
                  SizedBox(height: 20),
                  _cardTalk(),
                  SizedBox(height: 100),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _soulCard() {
    return utils.cardSession(
      text: "Daily Tarot Soul Card",
      child: GestureDetector(
        onTap: () {
          Navigator.of(
            context,
          ).push(MaterialPageRoute(builder: (context) => CardScreen()));
        },
        child: Container(
          decoration: BoxDecoration(
            boxShadow: [utils.appShadow()],
            borderRadius: BorderRadius.circular(20),
          ),
          child: Stack(
            alignment: Alignment.bottomRight,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Image.asset(
                  "assets/image/daily_tarot_soul_card.png",
                ),
              ),
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 12,
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      "Soul Card",
                      style: TextStyle(
                        fontFamily: font.NanumMyeongjo,
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      "운명적인 나만의 데일리 카드!",
                      style: TextStyle(
                        fontFamily: font.NotoSansKR,
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    Text(
                      "매일 하루를 카운셀링 받으세요.",
                      style: TextStyle(
                        fontFamily: font.NotoSansKR,
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _dailyTarotList() {
    return utils.cardSession(
      text: "Daily Tarot List",
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: [
            GestureDetector(
              onTap: () {
                utils.showMessage(context, message: "연연 타로는 아직 준비 중입니다.");
              },
              child: cardImage(
                cardPath: "love_tarot.png",
                cardName: "인연 타로",
                cardText: "지금은 힘들지만 그래도,\n그 사람과 인연이 될 수 있을까?",
              ),
            ),
            SizedBox(width: 12),
            GestureDetector(
              onTap: () {
                utils.showMessage(context, message: "열매 타로는 아직 준비 중입니다.");
              },
              child: cardImage(
                cardPath: "fruit_tarot.png",
                cardName: "열매 타로",
                cardText: "지금 생각하고 있는 일은\n어떤 결과로 이어질까?",
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget cardImage({
    required String cardPath,
    required String cardName,
    required String cardText,
  }) {
    return Stack(
      alignment: Alignment.bottomLeft,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: Image.asset(
            "assets/image/$cardPath",
            height: 200,
          ),
        ),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 12, vertical: 14),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                cardName,
                style: TextStyle(
                  fontFamily: font.NotoSansKR,
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                cardText,
                style: TextStyle(
                  fontFamily: font.NotoSansKR,
                  color: Colors.white,
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _cardTalk() {
    return SizedBox(
      width: double.infinity,
      child: utils.cardSession(
        text: "Daily Master",
        child: GestureDetector(
          onTap: () {
            homeController.urlContext();
          },
          child: Center(
            child: Stack(
              alignment: Alignment.topLeft,
              children: [
                Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [utils.appShadow()],
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: Image.asset("assets/image/daily_master.png"),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 18, vertical: 20),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "당신만을 위한 상담",
                        style: TextStyle(
                          fontFamily: font.NanumMyeongjo,
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      Text(
                        "당신을 위해 모인 ‘데일리마스터’와 직접\n이야기를 나누어 보세요.",
                        style: TextStyle(
                          fontFamily: font.NanumMyeongjo,
                          color: Colors.white,
                          fontSize: 15,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
