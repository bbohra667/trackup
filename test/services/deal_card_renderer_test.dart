import 'package:flutter_test/flutter_test.dart';
import 'package:trackup/services/share/deal_card_renderer.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('DealCardRenderer generates a valid PNG image buffer', () async {
    const renderer = DealCardRenderer();
    final bytes = await renderer.renderCardPng(
      productName: 'Studio Monitor Headphones',
      host: 'audio.example.com',
      currentPrice: 129.99,
      previousPrice: 199.99,
      currencyCode: 'USD',
    );

    expect(bytes.length, greaterThan(1000));
    // Standard PNG magic header: 0x89 P N G
    expect(bytes.sublist(0, 4), [0x89, 0x50, 0x4E, 0x47]);
  });
}
