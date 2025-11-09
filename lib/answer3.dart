import 'package:flutter/material.dart';

class Answer3 extends StatefulWidget {
  const Answer3({super.key});

  @override
  State<Answer3> createState() => _CarWashCalculatorState();
}

class _CarWashCalculatorState extends State<Answer3> {
  int _basePrice = 150;
  bool _vacuum = false;
  bool _wax = false;

  // get = เหมือน property แต่สามารถมี logic
  int get totalPrice {
    int total = _basePrice;
    if (_vacuum) total += 50;
    if (_wax) total += 100;
    return total;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('คำนวณค่าบริการล้างรถ'),
        backgroundColor: Colors.deepPurple,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Dropdown ขนาดรถ
            DropdownButtonFormField<int>(
              decoration: InputDecoration(
                labelText: 'ขนาดรถ',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8.0),
                ),
                filled: true,
                fillColor: Colors.deepPurple[50],
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
              ),
              value: _basePrice,
              items: const [
                DropdownMenuItem(
                  value: 150,
                  child: Text('รถเล็ก (Small) - 150 บาท'),
                ),
                DropdownMenuItem(
                  value: 200,
                  child: Text('รถเก๋ง (Medium) - 200 บาท'),
                ),
                DropdownMenuItem(
                  value: 250,
                  child: Text('รถ SUV/กระบะ (Large) - 250 บาท'),
                ),
              ],
              onChanged: (value) {
                setState(() {
                  _basePrice = value!;
                });
              },
            ),
            const SizedBox(height: 16),
            // Checkbox Vacuum
            CheckboxListTile(
              value: _vacuum,
              onChanged: (value) {
                setState(() {
                  _vacuum = value!;
                });
              },
              title: const Text('ดูดฝุ่น (+50 บาท)'),
            ),
            // Checkbox Wax
            CheckboxListTile(
              value: _wax,
              onChanged: (value) {
                setState(() {
                  _wax = value!;
                });
              },
              title: const Text('เคลือบแว็กซ์ (+100 บาท)'),
            ),
            // Divider
            const Divider(thickness: 1, color: Colors.grey),
            const SizedBox(height: 16),
            // ราคารวม
            Text(
              'ราคารวม: $totalPrice บาท',
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}
