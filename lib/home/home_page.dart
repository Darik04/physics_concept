import 'package:flutter/material.dart';
import 'package:flutter_concepts/home/module_card.dart';
import 'package:flutter_concepts/routes/routes.dart';

class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: LayoutBuilder(builder: (context, snapshot) {
        return Scaffold(
          appBar: AppBar(
            title: Text(
              "Физика Концепции",
            ),
            elevation: 1,
            centerTitle: true,
          ),
          body: Container(
            child: GridView(
              padding: EdgeInsets.all(12),
              gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
                  maxCrossAxisExtent: 300,
                  childAspectRatio: 1.6,
                  crossAxisSpacing: 8,
                  mainAxisSpacing: 8),
              children: <Widget>[
                ModuleCard(
                  "Волновое Движение",
                  "Описывает различные формы волн, наложение волн, стоячие волны и т. д.",
                  onWaveTap,
                ),
                ModuleCard(
                  "Лучевая Оптика",
                  "Визуализация в реальном времени формулы линзы, формулы зеркала и т. д.",
                  onOpticsTap,
                ),
                ModuleCard(
                  "Анализ ошибок",
                  "Изучите концепции ошибок, их влияние, сравнения и т. д.",
                  onErrorTap,
                ),
                ModuleCard(
                  "Строитель графиков(Graph Plotter)",
                  "Постройка полиномиальных функций, чтобы понять их визуально",
                  onPlotterTap,
                )
              ],
            ),
          ),
        );
      }),
    );
  }

  void onWaveTap() {
    Navigator.pushNamed(context, Routes.waveMotion);
  }

  void onOpticsTap() {
    Navigator.pushNamed(context, Routes.rayOptics);
  }

  void onErrorTap() {
    Navigator.pushNamed(context, Routes.errorAnalysis);
  }

  void onPlotterTap() {
    Navigator.pushNamed(context, Routes.graphPlotter);
  }
}
