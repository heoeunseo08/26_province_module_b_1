import 'package:daily_tarot_module_b/utils/base_scaffold.dart';
import 'package:daily_tarot_module_b/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class BScaffold extends StatelessWidget {
  const BScaffold({super.key, required this.child});

  final Widget child;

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
            Positioned(
              top: 5,
              left: 0,
              child: IconButton(
                onPressed: () {
                  Navigator.of(context).pop();
                },
                icon: SvgPicture.asset(
                  "assets/icon/arrow_back.svg",
                  height: 26,
                ),
              ),
            ),
            child,
          ],
        ),
      ),
    );
  }
}
