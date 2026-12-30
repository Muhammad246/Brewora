import 'package:flutter_test/flutter_test.dart';
import 'package:mad_assignment_01_coffee/models/beverage.dart';

void main() {
  group('Beverage Model Unit Tests', () {
    test('Beverage price formatting in PKR', () {
      const beverage = Beverage(
        id: 'test_01',
        name: 'Caramel Latte',
        category: 'Hot Coffee',
        description: 'Smooth espresso with caramel',
        price: 520,
      );

      expect(beverage.formattedPrice, 'Rs. 520');
      expect(beverage.available, isTrue);
    });

    test('Beverage serialization to and from Map', () {
      const original = Beverage(
        id: 'bev_01',
        name: 'Classic Espresso',
        category: 'Hot Coffee',
        description: 'Rich espresso shot',
        price: 320,
        imageUrl: 'https://images.unsplash.com/sample',
        photographerName: 'Demi DeHerrera',
      );

      final map = original.toMap();
      expect(map['id'], 'bev_01');
      expect(map['name'], 'Classic Espresso');
      expect(map['price'], 320);

      final deserialized = Beverage.fromMap(map, 'bev_01');
      expect(deserialized.id, original.id);
      expect(deserialized.name, original.name);
      expect(deserialized.price, original.price);
      expect(deserialized.formattedPrice, 'Rs. 320');
    });
  });
}
