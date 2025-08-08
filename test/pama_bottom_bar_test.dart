import 'package:flutter_test/flutter_test.dart';
import 'package:pama_bottom_bar/pama_bottom_bar.dart';

void main() {
  test('adds one to input values', () {
    final calculator = PamaBottomBar(items: []);
    expect(calculator.items.length, 0);
  });
}
