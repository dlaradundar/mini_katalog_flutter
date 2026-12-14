import 'package:flutter/material.dart';
import 'models/cart_item.dart';
import 'models/product_model.dart';
import 'screens/cart_screen.dart';
import 'screens/home_screen.dart';
import 'screens/product_detail_screen.dart';

void main() {
  runApp(const MiniCatalogApp());
}

class MiniCatalogApp extends StatefulWidget {
  const MiniCatalogApp({super.key});

  @override
  State<MiniCatalogApp> createState() => _MiniCatalogAppState();
}

class _MiniCatalogAppState extends State<MiniCatalogApp> {
  final List<CartItem> _cartItems = [];

  void _addToCart(Product product) {
    setState(() {
      final int existingIndex = _cartItems.indexWhere(
        (item) => item.product.id == product.id,
      );
      if (existingIndex != -1) {
        final CartItem existing = _cartItems[existingIndex];
        _cartItems[existingIndex] = existing.copyWith(
          quantity: existing.quantity + 1,
        );
      } else {
        _cartItems.add(CartItem(product: product, quantity: 1));
      }
    });
  }

  void _updateCartQuantity(int productId, int delta) {
    setState(() {
      final int index = _cartItems.indexWhere(
        (item) => item.product.id == productId,
      );
      if (index == -1) return;

      final int nextQuantity = _cartItems[index].quantity + delta;
      if (nextQuantity <= 0) {
        _cartItems.removeAt(index);
      } else {
        _cartItems[index] = _cartItems[index].copyWith(quantity: nextQuantity);
      }
    });
  }

  void _removeFromCart(int productId) {
    setState(() {
      _cartItems.removeWhere((item) => item.product.id == productId);
    });
  }

  void _restoreCartItem(CartItem item, int index) {
    setState(() {
      final int existingIndex = _cartItems.indexWhere(
        (existing) => existing.product.id == item.product.id,
      );
      if (existingIndex != -1) {
        final CartItem existing = _cartItems[existingIndex];
        _cartItems[existingIndex] = existing.copyWith(
          quantity: existing.quantity + item.quantity,
        );
      } else {
        final int safeIndex = index.clamp(0, _cartItems.length);
        _cartItems.insert(safeIndex, item);
      }
    });
  }

  void _clearCart() {
    setState(() {
      _cartItems.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mini Katalog Uygulaması',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: Colors.white,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF007AFF),
          brightness: Brightness.light,
          surface: Colors.white,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.white,
          foregroundColor: Color(0xFF1D1D1F),
          elevation: 0,
        ),
      ),
      initialRoute: HomeScreen.routeName,
      routes: {
        HomeScreen.routeName: (context) => HomeScreen(
              cartItems: _cartItems,
            ),
        ProductDetailScreen.routeName: (context) => ProductDetailScreen(
              onAddToCart: _addToCart,
            ),
        CartScreen.routeName: (context) => CartScreen(
              cartItems: _cartItems,
              onUpdateQuantity: _updateCartQuantity,
              onRemoveFromCart: _removeFromCart,
              onRestoreCartItem: _restoreCartItem,
              onClearCart: _clearCart,
            ),
      },
    );
  }
}
