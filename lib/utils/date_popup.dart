import 'package:daily_tarot_module_b/utils/utils.dart';
import 'package:flutter/material.dart';

class DatePopup extends StatefulWidget {
  const DatePopup({super.key});

  @override
  State<DatePopup> createState() => _DatePopupState();
}

class _DatePopupState extends State<DatePopup> {
  int _year = DateTime.now().year;
  int _month = DateTime.now().month;
  int _day = DateTime.now().day;

  final int minYear = 1900;
  final int maxYear = DateTime.now().year;

  int daysInMonth(int year, int month) => DateTime(year, month + 1, 0).day;

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 14),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xff3A1360), Color(0xff210A37)],
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "생년월일 선택",
              style: TextStyle(
                fontFamily: font.NotoSansKR,
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.w500,
              ),
            ),
            Divider(color: Colors.white38),
            SizedBox(height: 8),
            SizedBox(
              height: 44 * 3,
              child: Row(
                children: [
                  _wheel(
                    flex: 3,
                    count: maxYear - minYear + 1,
                    initial: _year - minYear,
                    label: (i) => '${minYear + i}',
                    onChanged: (i) => setState(() {
                      _year = minYear + i;
                      _day = _day.clamp(1, daysInMonth(_year, _month));
                    }),
                  ),
                  _wheel(
                    flex: 2,
                    count: 12,
                    initial: _month - 1,
                    label: (i) => '${i + 1}'.padLeft(2, '0'),
                    onChanged: (i) => setState(() {
                      _month = i + 1;
                      _day = _day.clamp(1, daysInMonth(_year, _month));
                    }),
                  ),
                  _wheel(
                    flex: 2,
                    count: daysInMonth(_year, _month),
                    initial: _day - 1,
                    label: (i) => '${i + 1}'.padLeft(2, '0'),
                    onChanged: (i) => setState(() => _day = i + 1),
                  ),
                ],
              ),
            ),
            SizedBox(height: 8),
            Divider(color: Colors.white38),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                GestureDetector(
                  onTap: () => Navigator.of(context).pop(),
                  child: Text(
                    "취소",
                    style: TextStyle(
                      fontFamily: font.NotoSansKR,
                      color: Colors.white,
                      fontSize: 18,
                    ),
                  ),
                ),
                SizedBox(width: 20),
                GestureDetector(
                  onTap: () =>
                      Navigator.of(context).pop(DateTime(_year, _month, _day)),
                  child: Text(
                    "선택",
                    style: TextStyle(
                      fontFamily: font.NotoSansKR,
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _wheel({
    required int flex,
    required int count,
    required int initial,
    required String Function(int) label,
    required ValueChanged<int> onChanged,
  }) {
    final controller = FixedExtentScrollController(initialItem: initial);
    return Expanded(
      flex: flex,
      child: Stack(
        alignment:AlignmentGeometry.center,
        children: [
          Container(
            alignment: Alignment.center,
            height: 44,
            width: 16,
            margin: EdgeInsets.symmetric(vertical: 44),
            decoration: BoxDecoration(
              border: Border.symmetric(
                horizontal: BorderSide(width: 2, color: Colors.white38),
              ),
            ),
          ),
          ListWheelScrollView.useDelegate(
            controller: controller,
            itemExtent: 44,
            diameterRatio: 100,
            physics: FixedExtentScrollPhysics(),
            onSelectedItemChanged: onChanged,
            childDelegate: ListWheelChildBuilderDelegate(
              childCount: count,
              builder: (context, index) {
                final selected = controller.selectedItem == index;
                return Center(
                  child: Text(
                    label(index),
                    style: TextStyle(
                      fontFamily: font.NotoSansKR,
                      color: selected ? Colors.white : Colors.white38,
                      fontSize: 20,
                      fontWeight: selected ? FontWeight.bold : FontWeight.w600,
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
