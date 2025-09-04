import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'BMI Calculator',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const BMIScreen(),
    );
  }
}

class BMIScreen extends StatefulWidget {
  const BMIScreen({super.key});

  @override
  State<BMIScreen> createState() => _BMIScreenState();
}

class _BMIScreenState extends State<BMIScreen> {
  final _heightController = TextEditingController(); // cm
  final _weightController = TextEditingController(); // kg

  double? _bmi;
  String? _category;
  String? _error;

  @override
  void dispose() {
    _heightController.dispose();
    _weightController.dispose();
    super.dispose();
  }

  void _calculate() {
    setState(() {
      _error = null;
      _bmi = null;
      _category = null;
    });

    final hText = _heightController.text.replaceAll(',', '.').trim();
    final wText = _weightController.text.replaceAll(',', '.').trim();

    if (hText.isEmpty || wText.isEmpty) {
      setState(() => _error = "Fyll i både längd och vikt.");
      return;
    }

    final heightCm = double.tryParse(hText);
    final weightKg = double.tryParse(wText);

    if (heightCm == null || weightKg == null || heightCm <= 0 || weightKg <= 0) {
      setState(() => _error = "Ogiltiga siffror. Använd bara tal större än 0.");
      return;
    }

    final heightM = heightCm / 100.0;
    final bmi = weightKg / (heightM * heightM);

    setState(() {
      _bmi = double.parse(bmi.toStringAsFixed(1));
      _category = _bmiCategory(_bmi!);
    });
  }

  String _bmiCategory(double bmi) {
    if (bmi < 18.5) return "Undervikt";
    if (bmi < 25) return "Normalvikt";
    if (bmi < 30) return "Övervikt";
    return "Fetma";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('BMI Calculator')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              "Ange din längd (cm) och vikt (kg)",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _heightController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "Längd (cm)",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _weightController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "Vikt (kg)",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: _calculate,
              child: const Text("Räkna ut BMI"),
            ),
            const SizedBox(height: 16),
            if (_error != null)
              Text(
                _error!,
                style: const TextStyle(color: Colors.red),
              ),
            if (_bmi != null && _category != null)
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Ditt BMI: $_bmi",
                          style: const TextStyle(
                              fontSize: 20, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 8),
                      Text("Kategori: $_category",
                          style: const TextStyle(fontSize: 16)),
                      const SizedBox(height: 8),
                      const Text("Formel: vikt (kg) / (längd (m))²"),
                    ],
                  ),
                ),
              ),
            const Spacer(),
            const Text(
              "Observera: BMI är ett grovt mått och tar inte hänsyn till muskelmassa.",
              style: TextStyle(fontSize: 12, fontStyle: FontStyle.italic),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}