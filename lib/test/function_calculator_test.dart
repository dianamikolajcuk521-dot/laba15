import 'package:flutter_test/flutter_test.dart';
import 'package:laba15/function_calculator.dart'; // заміни "laba15" на назву проєкту

void main() {
  final calculator = FunctionCalculator();

  test('Test for x = 0', () {
    expect(calculator.calculateY(0), equals(-9));
  });

  test('Test for x = 1', () {
    final result = calculator.calculateY(1);
    expect(result, closeTo(-8, 0.0001));
  });

  test('Test for x = 2', () {
    final result = calculator.calculateY(2);
    expect(result, closeTo(35, 0.0001));
  });
}
