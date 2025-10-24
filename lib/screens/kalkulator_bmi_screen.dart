import 'package:flutter/material.dart';
import '../widgets/gender_selector.dart';
import '../widgets/result_card.dart';

class TampilanKalkulatorBMI extends StatefulWidget {
  const TampilanKalkulatorBMI({super.key});

  @override
  State<TampilanKalkulatorBMI> createState() => _TampilanKalkulatorBMIState();
}

class _TampilanKalkulatorBMIState extends State<TampilanKalkulatorBMI> {
  final _bbcontroller = TextEditingController();
  final _tbcontroller = TextEditingController();

  double? hasil;
  String komentar = "";
  String? gender;

  void hitung() {
    final double berat = double.tryParse(_bbcontroller.text) ?? 0;
    final double tinggiInCm = double.tryParse(_tbcontroller.text) ?? 0;

    setState(() {
      if (gender == null) {
        komentar = "Kelamin kamu apa?";
        hasil = null;
        return;
      }

      if (berat > 0 && tinggiInCm > 0) {
        final double tinggiInM = tinggiInCm / 100;
        final double bmi = berat / (tinggiInM * tinggiInM);
        hasil = bmi;

        if (gender == "pria") {
          if (bmi < 18) {
            komentar = "Kekurangan berat badan";
          } else if (bmi < 25) {
            komentar = "Ideal";
          } else if (bmi < 30) {
            komentar = "Overweight";
          } else if (bmi < 40) {
            komentar = "Obesitas";
          } else {
            komentar = "Obesitas Parah";
          }
        } else if (gender == "wanita") {
          if (bmi < 17) {
            komentar = "Kekurangan berat badan";
          } else if (bmi < 20) {
            komentar = "Ideal";
          } else if (bmi < 25) {
            komentar = "Overweight";
          } else if (bmi < 35) {
            komentar = "Obesitas";
          } else {
            komentar = "Obesitas Parah";
          }
        }
      } else {
        hasil = null;
        komentar = "Masukkan data yang valid";
      }
    });
  }

  void reset() {
    setState(() {
      _bbcontroller.clear();
      _tbcontroller.clear();
      hasil = null;
      komentar = "";
      gender = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Kalkulator BMI"), centerTitle: true),
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.black, Colors.blueGrey],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),

        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              const SizedBox(height: 20),

              
              SizedBox(
                width: 200,
                height: 55,
                child: TextField(
                  controller: _bbcontroller,
                  decoration: InputDecoration(
                    labelText: 'Berat Badan',
                    hintText: 'Masukkan berat badan',
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(5),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 20),

             
              SizedBox(
                width: 200,
                height: 55,
                child: TextField(
                  controller: _tbcontroller,
                  decoration: InputDecoration(
                    labelText: 'Tinggi Badan',
                    hintText: 'Masukkan tinggi badan',
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(5),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 20),

             
              GenderSelector(
                gender: gender,
                onGenderSelected: (value) {
                  setState(() {
                    gender = value;
                  });
                },
              ),

              const SizedBox(height: 40),

              
              ElevatedButton(
                onPressed: hitung,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.amber,
                  foregroundColor: Colors.black,
                ),
                child: const Text("Hitung BMI"),
              ),

              const SizedBox(height: 20),

              
              ElevatedButton(
                onPressed: reset,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.amber,
                  foregroundColor: Colors.black,
                ),
                child: const Text("Reset"),
              ),

              
              ResultCard(hasil: hasil, Komentar: komentar),
            ],
          ),
        ),
      ),
    );
  }
}
