import '../core/constants/app_constants.dart';

/// Immutable data model representing a beverage item in the Brewora menu.
class Beverage {
  final String id;
  final String name;
  final String category;
  final String description;
  final int price; // Price in PKR (Rs.)
  final String? imageUrl;
  final String? photographerName;
  final String? photographerProfileUrl;
  final String? imageSourceUrl;
  final bool available;

  const Beverage({
    required this.id,
    required this.name,
    required this.category,
    required this.description,
    required this.price,
    this.imageUrl,
    this.photographerName,
    this.photographerProfileUrl,
    this.imageSourceUrl,
    this.available = true,
  });

  /// Formatted price string in PKR with thousands separator (e.g., "Rs. 1,000").
  String get formattedPrice => AppConstants.formatCurrency(price);

  /// Map representation for Firebase Realtime Database serialization.
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'category': category,
      'description': description,
      'price': price,
      'imageUrl': imageUrl,
      'photographerName': photographerName,
      'photographerProfileUrl': photographerProfileUrl,
      'imageSourceUrl': imageSourceUrl,
      'available': available,
    };
  }

  factory Beverage.fromMap(Map<String, dynamic> map, String docId) {
    return Beverage(
      id: docId,
      name: map['name'] ?? '',
      category: map['category'] ?? '',
      description: map['description'] ?? '',
      price: (map['price'] as num?)?.toInt() ?? 0,
      imageUrl: map['imageUrl'] as String?,
      photographerName: map['photographerName'] as String?,
      photographerProfileUrl: map['photographerProfileUrl'] as String?,
      imageSourceUrl: map['imageSourceUrl'] as String?,
      available: map['available'] as bool? ?? true,
    );
  }
}
