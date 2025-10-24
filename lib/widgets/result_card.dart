 import 'package:flutter/material.dart';

class ResultCard extends StatelessWidget {
  final double? hasil;
  final String Komentar;

  const ResultCard({
    super.key,
    required this.hasil,
    required this.Komentar,
  });
 
 @override
  Widget build(BuildContext context) {
    return
  Container(
  margin: const EdgeInsets.symmetric(vertical: 20), 
  padding: const EdgeInsets.all(16), 
  width: 250, 
  decoration: BoxDecoration(
    color: Colors.white,
    borderRadius: BorderRadius.circular(10), 
    border: Border.all(color: Colors.grey.shade400), 
    boxShadow: [
      BoxShadow(
        color: Colors.grey.withOpacity(0.3),
        blurRadius: 5,
        offset: Offset(0, 3),
      ),
    ],
  ),
  
  child: Column(
    children: [
      Text(
        "Hasil:",
        style: TextStyle(fontSize: 18),
      ),
      SizedBox(height: 8),
      Text(
        hasil?.toStringAsFixed(1) ?? "--",
        style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
      ),
      SizedBox(height: 8),
      Text(
        Komentar,
        style: TextStyle(fontSize: 16),
        textAlign: TextAlign.center,
      ),
    ],
  ),
);
  }
}