import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_concepts/utils/screen_utils.dart';
import 'package:json_table/json_table.dart';

class ErrorCard extends StatefulWidget {
  ErrorCard();

  @override
  _ErrorCardState createState() => _ErrorCardState();
}

class _ErrorCardState extends State<ErrorCard>
    with SingleTickerProviderStateMixin {
  List map = [];

  @override
  void initState() {
    super.initState();
    for (int i = 0; i <= 20; i++) {
      var r2 = 14.0;
      var r1 = (12 + (14 - 12) / 20 * i);
      var a1 = (math.pi * r2 * r2) - (math.pi * r1 * r1);
      var a2 = 2 * math.pi * r1 * (r2 - r1);
      map.add({
        "R₂": r2.toStringAsFixed(1),
        "R₁": r1.toStringAsFixed(1),
        "A₁": a1.toStringAsFixed(1),
        "A₂": a2.toStringAsFixed(1),
        "ΔR = R₂-R₁": (r2-r1).toStringAsFixed(1),
        "ΔA = A₁-A₂": (a1 - a2).toStringAsFixed(1),
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    var children = [
      JsonTable(map),
      Image.asset(
        'assets/images/disc.png',
        height: 300,
      ),
    ];
    return Container(
      color: Colors.grey[200],
      margin: EdgeInsets.symmetric(vertical: 6),
      padding: EdgeInsets.symmetric(vertical: 12, horizontal: 16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          Text(
            "Разница между площадями пончика по двум формулам",
            textAlign: TextAlign.start,
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          SizedBox(
            height: 8,
          ),
          Text(
            "Здесь мы вычисляем разницу между площадями пончика, заданную двумя формулами.\n"
            "A₁ - это правильная формула для расчета площади.\n"
            "A₂ - это формула, которую мы используем при расчете элементарной площади.\n\n"
            "Мы пытаемся доказать, почему A₂ остается в силе, когда R₂ - R₁ или разница между двумя радиусами очень-очень мала",
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 14,
              height: 1.5,
            ),
          ),
          SizedBox(
            height: 8,
          ),
          Text(
            "A₁ = πR₂² - πR₁²"
            "\n"
            "A₂ = 2πR₁ (R₂ - R₁) = 2πR₁ ΔR",
            textAlign: TextAlign.center,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
              height: 1.5,
            ),
          ),
          SizedBox(
            height: isSmallScreen(context) ? 8 : 32,
          ),
          isSmallScreen(context)
              ? Column(
                  children: children.reversed.toList(),
                )
              : Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: children,
                ),
          SizedBox(
            height: 16,
          ),
          Text(
            "При уменьшении разницы между двумя радиусами обе формулы площади дают одинаковый результат."
            "Следовательно, формула, которую мы используем для расчета площади элементарного кольца, остается в силе",
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 14,
              height: 1.5,
            ),
          ),
          SizedBox(
            height: 8,
          ),
        ],
      ),
    );
  }
}
