import 'dart:convert';
import 'dart:io';

/// Development utility script to query official Unsplash API for beverage photographs.
/// Run via: `dart scripts/unsplash_image_fetcher.dart`
/// Requires environment variable: `UNSPLASH_ACCESS_KEY`
Future<void> main() async {
  final accessKey = Platform.environment['UNSPLASH_ACCESS_KEY'];

  if (accessKey == null || accessKey.isEmpty) {
    print('====================================================');
    print('WARNING: UNSPLASH_ACCESS_KEY environment variable not set.');
    print('To fetch live Unsplash imagery:');
    print('1. Register for an Unsplash developer account at https://unsplash.com/developers');
    print('2. Create an application to receive an Access Key.');
    print('3. Set the environment variable:');
    print('   PowerShell: \$env:UNSPLASH_ACCESS_KEY="your_access_key"');
    print('   Cmd: set UNSPLASH_ACCESS_KEY=your_access_key');
    print('4. Run this script again.');
    print('====================================================');
    return;
  }

  print('Unsplash Access Key detected. Querying Unsplash API...');

  final beverages = [
    'Classic Espresso',
    'Cappuccino',
    'Caramel Latte',
    'Dark Chocolate Mocha',
    'Iced Americano',
    'Vanilla Iced Latte',
    'Salted Caramel Frappe',
    'Signature Cold Brew',
    'Matcha Latte',
    'Kashmiri Chai',
    'Peach Iced Tea',
    'Honey Lemon Tea',
    'Strawberry Lemonade',
    'Mint Mojito',
    'Mango Smoothie',
    'Blueberry Milkshake',
  ];

  final client = HttpClient();

  for (final beverage in beverages) {
    try {
      final uri = Uri.parse(
        'https://api.unsplash.com/search/photos?query=${Uri.encodeComponent(beverage)}&per_page=1&orientation=squarish',
      );
      final request = await client.getUrl(uri);
      request.headers.set('Authorization', 'Client-ID $accessKey');

      final response = await request.close();
      if (response.statusCode == 200) {
        final body = await response.transform(utf8.decoder).join();
        final data = jsonDecode(body);
        final results = data['results'] as List?;
        if (results != null && results.isNotEmpty) {
          final photo = results.first;
          final imageUrl = photo['urls']['regular'];
          final photographer = photo['user']['name'];
          final photographerUrl = photo['user']['links']['html'];

          print('----------------------------------------');
          print('Beverage: $beverage');
          print('Image URL: $imageUrl');
          print('Photographer: $photographer');
          print('Photographer Profile: $photographerUrl');
        }
      } else {
        print('API request failed for $beverage with status code: ${response.statusCode}');
      }
    } catch (e) {
      print('Error fetching image for $beverage: $e');
    }
  }

  client.close();
}
