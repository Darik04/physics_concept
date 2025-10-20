import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_concepts/common/about_widget.dart';
import 'package:flutter_concepts/wave/common/overlapping_wave_motion.dart';
import 'package:flutter_concepts/wave/common/super_impose_wave_motion.dart';
import 'package:flutter_concepts/wave/common/wave_motion.dart';
import 'package:flutter_concepts/wave/model/overlapping_waves.dart';
import 'package:flutter_concepts/wave/model/super_impose_waves.dart';
import 'package:flutter_concepts/wave/model/wave.dart';

class WavePage extends StatefulWidget {
  @override
  _WavePageState createState() => _WavePageState();
}

class _WavePageState extends State<WavePage>
    with SingleTickerProviderStateMixin {
  static final _wave1 = Wave(
    title: "Синусоидальная волна, распространяющаяся в прямом направлении с фазой 0°",
    description: "- знак указывает на движение волны вперед",
    amplitude: 50,
    wavelength: 100,
    frequency: 1000,
    phase: 0,
    color: Colors.red,
  );
  static final _wave1b = Wave(
    title: "Синусоидальная волна, распространяющаяся в прямом направлении с фазой 180°",
    description: "Обратите внимание, как изменение фазы вызывает изменение волны.",
    amplitude: 50,
    wavelength: 100,
    frequency: 1000,
    phase: pi,
    color: Colors.blue,
  );
  static final _wave1a = Wave(
    title: "Синусоидальная волна, движущаяся в обратном направлении",
    description: "Знак + указывает на то, что волна движется назад.",
    amplitude: 50,
    wavelength: 100,
    frequency: 1000,
    phase: 0,
    color: Colors.red,
    forward: false,
  );
  static final _wave2 = Wave(
    title: "Синусоидальная волна, движущаяся в прямом направлении",
    description:
        "Обратите внимание, как уменьшение длины волны при фиксированной частоте приводит к замедлению волны.\n"
        "Увеличение амплитуды приводит к тому, что волна растягивается вертикально.",
    amplitude: 80,
    wavelength: 70,
    frequency: 1000,
    phase: 0,
    color: Colors.green,
  );
  final list = [_wave1, _wave1b, _wave2, _wave1a];
  final overlap1 = OverlappingWaves(
    list: [_wave1, _wave2],
    title: "Волны разной длины",
    description:
        "Лучшее визуальное представление двух волн с разной длиной волны, амплитудой, но одинаковой частотой",
  );
  final overlap2 = OverlappingWaves(
    list: [
      _wave1,
      _wave1a
        ..phase = pi
        ..color = Colors.blue
        ..forward = true
    ],
    title: "Противофазные волны",
    description: "Те же две волны, только одна из них сдвинута по фазе на 180°",
  );

  final superImpose1 = SuperImposeWaves(
    list: [
      _wave1.copyWith(color: Colors.grey[500], phase: 0, width: 2),
      _wave1a.copyWith(
          amplitude: 80, color: Colors.black54, phase: 0, width: 2),
    ],
    title: "Наложение волн",
    description:
        "Демонстрация наложения двух одинаковых волн с разными амплитудами",
  );

  final superImpose2 = SuperImposeWaves(
    list: [
      _wave1.copyWith(color: Colors.grey[500], width: 2),
      _wave1a.copyWith(color: Colors.black54, forward: false, width: 2),
    ],
    title: "Стоячие волны",
    description:
        "Две одинаковые волны, движущиеся в противоположных направлениях, порождают стоячие волны. Обратите внимание, что эти волны не распространяются. См. узлы и пучности.",
  );
  final superImpose3 = SuperImposeWaves(
    list: [
      _wave1.copyWith(color: Colors.grey[500], width: 2,frequency: 1000,wavelength: 108),
      _wave1.copyWith(color: Colors.black54, width: 2, frequency: 1080,wavelength: 100),
    ],
    title: "Частота биений в звуковых волнах",
    description:
        "Две звуковые волны, распространяющиеся в одном направлении, имеющие одинаковую амплитуду, но разные частоты, порождают явление, известное как биения.",
  );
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
        title: Text("Волновое Движение"),
        actions: <Widget>[
          Container(
            margin: EdgeInsets.symmetric(vertical: 16, horizontal: 16),
            child: AnimatedBuilder(
              animation: _controller,
              builder: (context, _) => Text(
                "t = ${_controller.value.toStringAsFixed(0)} сек",
                style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                    color: Colors.white),
              ),
            ),
          ),
        ],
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
                      "A=Амплитуда λ=Длина волны f=Частота Φ=Фаза\n"
                      "y=Asin(kx-wt+Φ)\n"
                      "k=2π/λ  w=2πf",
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
                for (final wave in list)
                  AnimatedBuilder(
                    animation: _controller,
                    builder: (context, _) =>
                        WaveMotion(wave, _controller.value),
                  ),
                AnimatedBuilder(
                  animation: _controller,
                  builder: (context, _) => OverlappingWaveMotion(
                    overlap2,
                    _controller.value,
                  ),
                ),
                AnimatedBuilder(
                  animation: _controller,
                  builder: (context, _) => OverlappingWaveMotion(
                    overlap1,
                    _controller.value,
                  ),
                ),
                AnimatedBuilder(
                  animation: _controller,
                  builder: (context, _) => SuperImposeWaveMotion(
                    superImpose1,
                    _controller.value,
                  ),
                ),
                AnimatedBuilder(
                  animation: _controller,
                  builder: (context, _) => SuperImposeWaveMotion(
                    superImpose2,
                    _controller.value,
                  ),
                ),
                AnimatedBuilder(
                  animation: _controller,
                  builder: (context, _) => SuperImposeWaveMotion(
                    superImpose3,
                    _controller.value,
                  ),
                ),
                AboutWidget(),
              ],
            ),
            Positioned(
              right: 12,
              top: 4,
              child: ElevatedButton(
                // elevation: 1,
                // focusElevation: 1,
                // highlightElevation: 1,
                // hoverElevation: 1,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    Icon(
                      _controller.isAnimating ? Icons.pause : Icons.play_arrow,
                      size: 20,
                    ),
                    SizedBox(
                      width: 4,
                    ),
                    Text(_controller.isAnimating ? "ПАУЗА" : "ЗАПУСК")
                  ],
                ),
                onPressed: () {
                  setState(() {
                    if (_controller.isAnimating)
                      _controller.stop();
                    else
                      _controller.repeat();
                  });
                },
              ),
            )
          ],
        ),
      ),
    );
  }
}
