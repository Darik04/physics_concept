import 'package:flutter/material.dart';
import 'package:flutter_concepts/common/about_widget.dart';
import 'package:flutter_concepts/optics/ray_diagram.dart';

class OpticsPage extends StatefulWidget {
  @override
  _OpticsPageState createState() => _OpticsPageState();
}

class _OpticsPageState extends State<OpticsPage>
    with SingleTickerProviderStateMixin {
  AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      lowerBound: 0,
      upperBound: 200,
      duration: const Duration(seconds: 200),
      vsync: this,
    );
    _controller.repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 1,
        title: Text("Оптика: диаграмма лучей выпуклой линзы"),
        actions: <Widget>[],
      ),
      body: Container(
        child: Stack(
          children: <Widget>[
            ListView(
              padding: EdgeInsets.symmetric(
                vertical: 4,
              ),
              children: <Widget>[
                Container(
                  margin: EdgeInsets.symmetric(vertical: 12, horizontal: 16),
                  child: AnimatedBuilder(
                    animation: _controller,
                    builder: (context, _) => Text(
                      "u = Расстояние до объекта v = Расстояние до изображения\n"
                      "f = фокусное расстояние объектива",
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.black54,
                        height: 1.5,
                      ),
                      textAlign: TextAlign.center,
                      softWrap: true,
                    ),
                  ),
                ),
                RayDiagram("Диаграмма лучей предмета простой выпуклой линзы"),
                RayDiagram(
                  "Диаграмма лучей объекта простой вогнутой линзы",
                  f: -100,
                ),
                AboutWidget(),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
