import 'package:flutter/material.dart';
import 'function_calculator.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'CS-31: Diyana\'s last Flutter App', // Для системного заголовку
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const FunctionScreen(),
    );
  }
}

class FunctionScreen extends StatefulWidget {
  const FunctionScreen({super.key});

  @override
  State<FunctionScreen> createState() => _FunctionScreenState();
}

class _FunctionScreenState extends State<FunctionScreen> {
  double x = 0;
  double y = 0;
  final FunctionCalculator calculator = FunctionCalculator();

  void _calculate() {
    setState(() {
      x += 7;
      y = calculator.calculateY(x);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('CS-31: Diyana\'s last Flutter App'), // ✅ Головний заголовок у UI
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('y = (x³ - 3)(x² + 3)', style: TextStyle(fontSize: 18)),
            const SizedBox(height: 20),
            Text('Значення x: ${x.toStringAsFixed(1)}', style: const TextStyle(fontSize: 20)),
            const SizedBox(height: 10),
            Text('Результат y: ${y.toStringAsFixed(2)}', style: const TextStyle(fontSize: 20)),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _calculate,
        tooltip: 'Обчислити',
        child: const Icon(Icons.pets), // Варіант 7
      ),
    );
  }
}
