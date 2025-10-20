import 'package:flutter/material.dart';
import 'package:wave/config.dart';
import 'package:wave/wave.dart';

/// The `CustomWaves` class creates a widget with custom wave configurations for a visually appealing
/// design.
class CustomWaves extends StatelessWidget {
  const CustomWaves({super.key});

  @override
  Widget build(BuildContext context) {
    return WaveWidget(
      config: CustomConfig(
        gradients: [
          [
            const Color.fromARGB(255, 235, 19, 174),
            const Color.fromARGB(255, 255, 0, 162),
          ],
          [
            const Color.fromARGB(255, 251, 0, 222),
            const Color.fromARGB(204, 255, 0, 217),
          ],
          [
            const Color.fromARGB(255, 1, 60, 255),
            const Color.fromARGB(240, 242, 0, 255),
          ],
          [
            const Color.fromARGB(255, 255, 7, 210),
            const Color.fromARGB(255, 242, 0, 255),
          ],
        ],
        durations: [30000, 21000, 18000, 50000],

        heightPercentages: [0.30, 0.28, 0.30, 0.26],
        blur: const MaskFilter.blur(BlurStyle.solid, 10),
        gradientBegin: Alignment.bottomLeft,
        gradientEnd: Alignment.topRight,
      ),
      waveAmplitude: 35,
      size: const Size(double.infinity, double.infinity),
    );
  }
}
