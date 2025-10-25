import 'package:flutter/material.dart';

void main() {
  runApp(const Kalkulator());
}

// Material App
class Kalkulator extends StatelessWidget {
  const Kalkulator({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: const TampilanKalkulator(),
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.indigo,
        scaffoldBackgroundColor: Colors.indigo[50],
      ),
    );
  }
}

class TampilanKalkulator extends StatefulWidget {
  const TampilanKalkulator({super.key});

  @override
  State<TampilanKalkulator> createState() => _TampilanKalkulatorState();
}

class _TampilanKalkulatorState extends State<TampilanKalkulator> {
  // Controller
  final _bbController = TextEditingController();
  final _tbController = TextEditingController();

  // Variabel
  double? scoreBMI;
  String kategori = "Masukkan Data";
  String jenisKelamin = "Laki-laki";

  // Fungsi menghitung BMI
  void hitungBMI() {
    double berat = double.tryParse(_bbController.text) ?? 0;
    double tinggi = double.tryParse(_tbController.text) ?? 0;

    setState(() {
      if (berat > 0 && tinggi > 0) {
        double bmi = berat / ((tinggi / 100) * (tinggi / 100));
        scoreBMI = bmi;

        // Kategori berdasarkan gender
        if (jenisKelamin == "Laki-laki") {
          if (bmi < 18.5) {
            kategori = "Kurus";
          } else if (bmi < 23) {
            kategori = "Normal";
          } else if (bmi < 27.5) {
            kategori = "Kelebihan Berat";
          } else {
            kategori = "Obesitas";
          }
        } else if (jenisKelamin == "Perempuan") {
          if (bmi < 18) {
            kategori = "Kurus";
          } else if (bmi < 24) {
            kategori = "Normal";
          } else if (bmi < 28) {
            kategori = "Kelebihan Berat";
          } else {
            kategori = "Obesitas";
          }
        }
      } else {
        scoreBMI = null;
        kategori = "Data tidak valid!";
      }
    });
  }

  // Fungsi reset
  void reset() {
    setState(() {
      _bbController.clear();
      _tbController.clear();
      scoreBMI = null;
      kategori = "Masukkan Data";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Kalkulator BMI"),
        centerTitle: true,
        backgroundColor: Colors.indigo,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const Icon(Icons.fitness_center, size: 80, color: Colors.indigo),
            const SizedBox(height: 10),
            const Text(
              "Hitung Indeks Massa Tubuh (BMI)",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.indigo,
              ),
            ),
            const SizedBox(height: 20),

            // Jenis Kelamin
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text("Jenis Kelamin: "),
                DropdownButton<String>(
                  value: jenisKelamin,
                  items: const [
                    DropdownMenuItem(
                      value: "Laki-laki",
                      child: Text("Laki-laki"),
                    ),
                    DropdownMenuItem(
                      value: "Perempuan",
                      child: Text("Perempuan"),
                    ),
                  ],
                  onChanged: (value) {
                    setState(() {
                      jenisKelamin = value!;
                    });
                  },
                ),
              ],
            ),
            const SizedBox(height: 15),

            // Input Berat Badan
            TextField(
              controller: _bbController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: "Berat Badan (kg)",
                prefixIcon: const Icon(Icons.monitor_weight),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            const SizedBox(height: 15),

            // Input Tinggi Badan
            TextField(
              controller: _tbController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: "Tinggi Badan (cm)",
                prefixIcon: const Icon(Icons.height),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            const SizedBox(height: 20),

            // Tombol Hitung dan Reset
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton.icon(
                  onPressed: hitungBMI,
                  icon: const Icon(Icons.calculate),
                  label: const Text("Hitung BMI"),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color.fromARGB(255, 199, 207, 250),
                    padding:
                        const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                  ),
                ),
                ElevatedButton.icon(
                  onPressed: reset,
                  icon: const Icon(Icons.refresh),
                  label: const Text("Reset"),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.redAccent,
                    padding:
                        const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 30),

            // Hasil BMI
            Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),
              elevation: 5,
              color: Colors.white,
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    const Text(
                      "Hasil BMI",
                      style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.indigo),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      scoreBMI != null
                          ? scoreBMI!.toStringAsFixed(1)
                          : "0.0",
                      style: const TextStyle(
                        fontSize: 40,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      kategori,
                      style: const TextStyle(
                        fontSize: 20,
                        color: Colors.indigo,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
