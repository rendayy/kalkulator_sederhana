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
      debugShowCheckedModeBanner: false,   // 🔥 Hilangkan tulisan DEBUG
      title: 'Kalkulator Provider',
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF1E1E1E),
        useMaterial3: true,
      ),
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
      appBar: AppBar(
        title: const Text("Modern Calculator"),
        centerTitle: true,
        backgroundColor: Colors.transparent,
      ),

      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            const Text(
              "Input Angka",
              style: TextStyle(
                fontSize: 18,
                color: Colors.white70,
              ),
            ),
            const SizedBox(height: 12),

            // FIELD 1
            _inputField("Angka pertama", c1),
            const SizedBox(height: 16),

            // FIELD 2
            _inputField("Angka kedua", c2),

            const SizedBox(height: 32),

            const Text(
              "Operasi Perhitungan",
              style: TextStyle(
                fontSize: 18,
                color: Colors.white70,
              ),
            ),
            const SizedBox(height: 16),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _button("+", () => calc.tambah(_get(c1), _get(c2))),
                _button("-", () => calc.kurang(_get(c1), _get(c2))),
                _button("×", () => calc.kali(_get(c1), _get(c2))),
                _button("÷", () => calc.bagi(_get(c1), _get(c2))),
              ],
            ),

            const SizedBox(height: 40),

            const Text(
              "Hasil",
              style: TextStyle(fontSize: 18, color: Colors.white70),
            ),
            const SizedBox(height: 10),

            Container(
              padding: const EdgeInsets.all(20),
              width: double.infinity,
              decoration: BoxDecoration(
                color: const Color(0xFF2A2A2A),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                calc.hasil.toString(),
                style: const TextStyle(
                  fontSize: 36,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
                textAlign: TextAlign.right,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Parse angka
  double _get(TextEditingController c) {
    return double.tryParse(c.text) ?? 0;
  }

  // Input field modern
  Widget _inputField(String label, TextEditingController ctl) {
    return TextField(
      controller: ctl,
      keyboardType: TextInputType.number,
      style: const TextStyle(color: Colors.white),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: const TextStyle(color: Colors.white60),
        filled: true,
        fillColor: const Color(0xFF2A2A2A),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }

  // Tombol modern elegan
  Widget _button(String text, VoidCallback onPressed) {
    return InkWell(
      onTap: onPressed,
      borderRadius: BorderRadius.circular(18),
      child: Container(
        width: 70,
        height: 70,
        decoration: BoxDecoration(
          color: Colors.blueAccent.withOpacity(0.20),
          borderRadius: BorderRadius.circular(18),
        ),
        alignment: Alignment.center,
        child: Text(
          text,
          style: const TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}
