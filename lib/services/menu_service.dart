import 'package:firebase_database/firebase_database.dart';

import '../models/beverage.dart';

class MenuService {
  final DatabaseReference _dbRef;

  MenuService({DatabaseReference? dbRef})
    : _dbRef = dbRef ?? FirebaseDatabase.instance.ref();

  Stream<List<Beverage>> getBeveragesStream() {
    return _dbRef.child('dishes').onValue.map((event) {
      final snapshot = event.snapshot;
      if (!snapshot.exists || snapshot.value == null) {
        return <Beverage>[];
      }

      final data = snapshot.value;
      final beverages = <Beverage>[];

      if (data is Map) {
        data.forEach((key, value) {
          if (value is Map) {
            final mapVal = Map<String, dynamic>.from(value);
            beverages.add(Beverage.fromMap(mapVal, key.toString()));
          }
        });
      }

      return beverages;
    });
  }
}
