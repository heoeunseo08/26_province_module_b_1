import 'package:daily_tarot_module_b/controller/home_controller.dart';
import 'package:daily_tarot_module_b/utils/b_scaffold.dart';
import 'package:daily_tarot_module_b/utils/utils.dart';
import 'package:flutter/material.dart';

ValueNotifier<int> moonCount = ValueNotifier(10);


class MoonScreen extends StatefulWidget {
  const MoonScreen({super.key});

  @override
  State<MoonScreen> createState() => _MoonScreenState();
}

class _MoonScreenState extends State<MoonScreen> {
  @override
  Widget build(BuildContext context) {
    return BScaffold(
      child: Column(
        children: [
          SizedBox(height: 40),
          utils.graphicText("달 충전",context),
          SizedBox(height: 30),
          Text(
            "현재 보유중인 달",
            style: TextStyle(
              fontFamily: font.NotoSansKR,
              color: Colors.white,
              fontWeight: FontWeight.w700,
              fontSize: 16,
            ),
          ),
          SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                decoration: BoxDecoration(boxShadow: [utils.appShadow()]),
                child: Image.asset(
                  "assets/image/moon.png",
                  height: 36,
                ),
              ),
              ValueListenableBuilder<int>(
                valueListenable: moonCount,
                builder: (context, value, child) {
                  return Text(
                    "${moonCount.value}",
                    style: TextStyle(
                      fontFamily: font.NotoSansKR,
                      color: Colors.white,
                      fontWeight: FontWeight.w800,
                      fontSize: 22,
                    ),
                  );
                },
              ),
            ],
          ),
          buyMoonSession(),
        ],
      ),
    );
  }

  Widget buyMoonSession() {
    return Column(
      children: [
        buyMoonCard(
          moon: moons.smailMoons(),
          moonName: "달 25개",
          moonDisCount: "약 750원 할인",
          moonPrice: "5,500원",
          index: 25,
        ),
        line(),
        buyMoonCard(
          moon: moons.smailMoons(),
          moonName: "달 50개",
          moonDisCount: "약 2,600원 할인",
          moonPrice: "9,900원",
          index: 50,
        ),
        line(),
        buyMoonCard(
          moon: moons.mediumMoons(),
          moonName: "달 75개",
          moonDisCount: "약 4,750원 할인",
          moonPrice: "14,000원",
          index: 75,
        ),
        line(),
        buyMoonCard(
          moon: moons.mediumMoons(),
          moonName: "달 100개",
          moonDisCount: "약 8,000원 할인",
          moonPrice: "17,000원",
          index: 100,
        ),
        line(),
        buyMoonCard(
          moon: moons.bigMoons(),
          moonName: "달 200개",
          moonDisCount: "약 17,000원 할인",
          moonPrice: "33,000원",
          index: 200,
        ),
        line(),
        buyMoonCard(
          moon: moons.bigMoons(),
          moonName: "달 300개",
          moonDisCount: "약 32,000원 할인",
          moonPrice: "55,000원",
          index: 300,
        ),
      ],
    );
  }

  Widget buyMoonCard({
    required Widget moon,
    required String moonName,
    required String moonDisCount,
    required String moonPrice,
    required int index,
  }) {
    return Padding(
      padding: EdgeInsets.only(right: 20),
      child: GestureDetector(
        onTap: () {
          setState(() {
            moonCount.value += index;
            homeController.setMoons();
            utils.showMessage(context, message: "달 $index개 결제되었습니다.");
          });
        },
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                moon,
                SizedBox(width: 10),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      moonName,
                      style: TextStyle(
                        fontFamily: font.NotoSansKR,
                        color: Colors.white,
                        fontSize: 17,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Text(
                      moonDisCount,
                      style: TextStyle(
                        fontFamily: font.NotoSansKR,
                        color: Color(0xffFFDD00),
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            Text(
              moonPrice,
              style: TextStyle(
                fontFamily: font.NotoSansKR,
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget line() {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 5),
      padding: EdgeInsets.symmetric(horizontal: 20),
      height: 1,
      width: MediaQuery.of(context).size.width - 26,
      color: Color(0xff523A6A),
    );
  }
}
