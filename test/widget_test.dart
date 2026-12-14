import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mini_katalog/main.dart';
import 'package:mini_katalog/screens/product_detail_screen.dart';
import 'package:mini_katalog/utils/price_formatter.dart';

void main() {
  test('PriceFormatter formats integers, thousands, and decimals', () {
    expect(PriceFormatter.format(249), '\$249');
    expect(PriceFormatter.format(1599), '\$1,599');
    expect(PriceFormatter.format(1234567), '\$1,234,567');
    expect(PriceFormatter.format(249.5), '\$249.50');
  });

  testWidgets('Discover loads products, filters by category/search, and updates cart',
      (WidgetTester tester) async {
    tester.view.physicalSize = const Size(412, 915);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const MiniCatalogApp());
    await tester.pumpAndSettle();

    expect(find.text('Discover'), findsOneWidget);
    expect(find.text('AirPods Pro (2nd Gen)'), findsOneWidget);
    expect(find.text('AirPods Max'), findsOneWidget);

    // Filter by Mac category
    await tester.tap(find.text('Mac'));
    await tester.pumpAndSettle();
    expect(find.text('MacBook Pro 14"'), findsOneWidget);
    expect(find.text('AirPods Pro (2nd Gen)'), findsNothing);

    // Search while in All category
    await tester.tap(find.text('All'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'MacBook');
    await tester.pumpAndSettle();
    expect(find.text('MacBook Pro 14"'), findsOneWidget);

    await tester.ensureVisible(find.text('MacBook Pro 14"'));
    await tester.tap(find.text('MacBook Pro 14"'));
    await tester.pumpAndSettle();

    expect(find.text('Description'), findsOneWidget);
    await tester.tap(find.text('Add to Cart'));
    await tester.pumpAndSettle();

    // Open cart from SnackBar action
    await tester.tap(find.text('View Cart'));
    await tester.pumpAndSettle();

    expect(find.text('Cart'), findsOneWidget);
    expect(find.text('1'), findsOneWidget);

    // Increase quantity
    await tester.tap(find.byIcon(Icons.add_rounded));
    await tester.pumpAndSettle();
    expect(find.text('2'), findsOneWidget);
  });

  testWidgets('ProductDetailScreen handles missing route arguments safely',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: ProductDetailScreen(onAddToCart: (_) {}),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Product not found'), findsOneWidget);
    expect(find.text('Go Back'), findsOneWidget);
  });
}
