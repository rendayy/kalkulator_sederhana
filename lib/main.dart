import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'calculator_provider.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => CalculatorProvider(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Kalkulator Provider',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const KalkulatorProviderPage(),
    );
  }
}

class KalkulatorProviderPage extends StatefulWidget {
  const KalkulatorProviderPage({super.key});

  @override
  State<KalkulatorProviderPage> createState() => _KalkulatorProviderPageState();
}

class _KalkulatorProviderPageState extends State<KalkulatorProviderPage> {
  final c1 = TextEditingController();
  final c2 = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final calc = Provider.of<CalculatorProvider>(context);

    return Scaffold(
      appBar: AppBar(title: const Text("Kalkulator Provider")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: c1,
              decoration: const InputDecoration(labelText: "Angka pertama"),
              keyboardType: TextInputType.number,
            ),
            TextField(
              controller: c2,
              decoration: const InputDecoration(labelText: "Angka kedua"),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 20),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(
                  onPressed: () {
                    calc.tambah(
                      double.parse(c1.text),
                      double.parse(c2.text),
                    );
                  },
                  child: const Text("+"),
                ),
                ElevatedButton(
                  onPressed: () {
                    calc.kurang(
                      double.parse(c1.text),
                      double.parse(c2.text),
                    );
                  },
                  child: const Text("-"),
                ),
                ElevatedButton(
                  onPressed: () {
                    calc.kali(
                      double.parse(c1.text),
                      double.parse(c2.text),
                    );
                  },
                  child: const Text("×"),
                ),
                ElevatedButton(
                  onPressed: () {
                    calc.bagi(
                      double.parse(c1.text),
                      double.parse(c2.text),
                    );
                  },
                  child: const Text("÷"),
                ),
              ],
            ),

            const SizedBox(height: 30),
            Text(
              "Hasil: ${calc.hasil}",
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            )
          ],
        ),
      ),
    );
  }
}
