import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
        title: 'Calculator salariu',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(colorSchemeSeed: Colors.indigo, useMaterial3: true),
        home: const SalaryPage(),
      );
}

enum TipAngajat { standard, faraScutire, itPark }

class SalaryPage extends StatefulWidget {
  const SalaryPage({super.key});
  @override
  State<SalaryPage> createState() => _SalaryPageState();
}

class _SalaryPageState extends State<SalaryPage> {
  final _brutCtrl = TextEditingController();
  TipAngajat _tip = TipAngajat.standard;
  String _rezultatNet = '';
  String _rezultatTaxe = '';

  void _calculeaza() {
    final brut = double.tryParse(_brutCtrl.text.replaceAll(',', '.'));
    if (brut == null || brut <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Introduceți un salariu brut valid!')),
      );
      return;
    }

    double taxe;
    if (_tip == TipAngajat.itPark) {
      taxe = brut * 0.07;
    } else {
      final cnam = brut * 0.09;
      final scutire = _tip == TipAngajat.standard ? 2475.0 : 0.0;
      var impozabil = brut - cnam - scutire;
      if (impozabil < 0) impozabil = 0;
      taxe = cnam + impozabil * 0.12;
    }

    setState(() {
      _rezultatTaxe = 'Total impozite: ${taxe.toStringAsFixed(2)} MDL';
      _rezultatNet = 'Salariu net: ${(brut - taxe).toStringAsFixed(2)} MDL';
    });
  }

  @override
  void dispose() {
    _brutCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Calculator salariu')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextField(
              controller: _brutCtrl,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              decoration: const InputDecoration(
                labelText: 'Salariu brut (MDL)',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            const Text('Tip angajat:', style: TextStyle(fontWeight: FontWeight.bold)),
            RadioListTile<TipAngajat>(
              title: const Text('Standard (cu scutire 2475)'),
              value: TipAngajat.standard,
              groupValue: _tip,
              onChanged: (v) => setState(() => _tip = v!),
            ),
            RadioListTile<TipAngajat>(
              title: const Text('Fără scutire personală'),
              value: TipAngajat.faraScutire,
              groupValue: _tip,
              onChanged: (v) => setState(() => _tip = v!),
            ),
            RadioListTile<TipAngajat>(
              title: const Text('Rezident IT Park (7%)'),
              value: TipAngajat.itPark,
              groupValue: _tip,
              onChanged: (v) => setState(() => _tip = v!),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: _calculeaza,
              child: const Text('Calculează'),
            ),
            const SizedBox(height: 24),
            Text(_rezultatNet,
                style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Text(_rezultatTaxe, style: const TextStyle(fontSize: 18)),
          ],
        ),
      ),
    );
  }
}