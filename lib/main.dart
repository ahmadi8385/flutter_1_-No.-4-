import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
  int satu = 5;
  int dua = 10;

  print(satu > dua);
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: CombineNumberPage());  
  }
}

class CombineNumberPage extends StatefulWidget {
  const CombineNumberPage({super.key});
  @override
  State<CombineNumberPage> createState() => _CombineNumberPageState();
}

class _CombineNumberPageState extends State<CombineNumberPage> {
  final TextEditingController input1 = TextEditingController();
  final TextEditingController input2 = TextEditingController();
  String result = "";

  void combineNumbers() {
    setState(() {
      double num1 = double.tryParse(input1.text) ?? 0;
      double num2 = double.tryParse(input2.text) ?? 0;
      result = (num1 + num2).toString();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Simple combine")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: input1,
              decoration: const InputDecoration(
                labelText: "input 1",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: input2,
              decoration: const InputDecoration(
                labelText: "Input 2",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            ElevatedButton( 
              onPressed: combineNumbers,
              child: const Text("total"),
            ),
            const SizedBox(height: 16),
            Text(result),
          ],
        ),
      ),
    );
  }
}
