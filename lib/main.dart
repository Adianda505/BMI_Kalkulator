import 'package:flutter/material.dart';
import 'screens/kalkulator_bmi_screen.dart';

void main() {
  runApp(KalkulatorBMI());
}

class KalkulatorBMI extends StatelessWidget {
  const KalkulatorBMI({super.key});


  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: TampilanKalkulatorBMI(),
      debugShowCheckedModeBanner: false,
    );
  }
}
