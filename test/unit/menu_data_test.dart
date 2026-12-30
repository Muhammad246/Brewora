import 'package:flutter_test/flutter_test.dart';
import 'package:mad_assignment_01_coffee/data/menu_data.dart';

void main() {
  group('MenuData Unit Tests', () {
    test('Menu defines 5 category options (All + 4 specific categories)', () {
      expect(MenuData.categories, [
        'All',
        'Hot Coffee',
        'Cold Coffee',
        'Tea & Matcha',
        'Refreshers',
      ]);
    });
  });
}
