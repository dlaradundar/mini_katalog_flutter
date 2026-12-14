import 'package:flutter/material.dart';
import '../models/cart_item.dart';
import '../models/product_model.dart';
import '../utils/price_formatter.dart';
import 'product_detail_screen.dart';

class CartScreen extends StatefulWidget {
  static const String routeName = '/cart';

  final List<CartItem> cartItems;
  final void Function(int productId, int delta) onUpdateQuantity;
  final ValueChanged<int> onRemoveFromCart;
  final void Function(CartItem item, int index) onRestoreCartItem;
  final VoidCallback onClearCart;

  const CartScreen({
    super.key,
    required this.cartItems,
    required this.onUpdateQuantity,
    required this.onRemoveFromCart,
    required this.onRestoreCartItem,
    required this.onClearCart,
  });

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  double get _totalPrice {
    double total = 0;
    for (final item in widget.cartItems) {
      total += item.totalPrice;
    }
    return total;
  }

  int get _totalItemCount {
    return widget.cartItems.fold<int>(
      0,
      (sum, item) => sum + item.quantity,
    );
  }

  void _handleUpdateQuantity(int productId, int delta) {
    widget.onUpdateQuantity(productId, delta);
    setState(() {});
  }

  void _handleRemoveItem(int index) {
    final CartItem removedItem = widget.cartItems[index];
    widget.onRemoveFromCart(removedItem.product.id);
    setState(() {});

    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${removedItem.product.name} removed from cart'),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        duration: const Duration(seconds: 3),
        action: SnackBarAction(
          label: 'Undo',
          textColor: const Color(0xFF64D2FF),
          onPressed: () {
            widget.onRestoreCartItem(removedItem, index);
            if (mounted) {
              setState(() {});
            }
          },
        ),
      ),
    );
  }

  Future<void> _openProductDetail(Product product) async {
    await Navigator.pushNamed(
      context,
      ProductDetailScreen.routeName,
      arguments: product,
    );
    if (mounted) {
      setState(() {});
    }
  }

  void _handleCheckout() {
    if (widget.cartItems.isEmpty) return;

    final int itemCount = _totalItemCount;
    final String totalFormatted = PriceFormatter.format(_totalPrice);

    widget.onClearCart();
    setState(() {});

    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        title: const Row(
          children: [
            Icon(Icons.check_circle_rounded, color: Color(0xFF34C759)),
            SizedBox(width: 10),
            Text(
              'Order Completed',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: Color(0xFF1D1D1F),
              ),
            ),
          ],
        ),
        content: Text(
          'Thank you! Your order of $itemCount item(s) totaling $totalFormatted has been placed.',
          style: const TextStyle(
            fontSize: 14,
            color: Color(0xFF48484A),
            height: 1.4,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text(
              'Done',
              style: TextStyle(
                fontWeight: FontWeight.w600,
                color: Color(0xFF007AFF),
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final bool isEmpty = widget.cartItems.isEmpty;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              child: Row(
                children: [
                  TextButton.icon(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(
                      Icons.arrow_back_ios_new_rounded,
                      size: 18,
                      color: Color(0xFF1D1D1F),
                    ),
                    label: const Text(
                      'Cart',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF1D1D1F),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: isEmpty ? _buildEmptyState() : _buildCartList(),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 16),
              child: Column(
                children: [
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 12,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF5F5F7),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Row(
                      children: [
                        const Icon(
                          Icons.info_outline_rounded,
                          size: 18,
                          color: Color(0xFF86868B),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            isEmpty
                                ? 'Free express shipping and Apple warranty included on all orders.'
                                : 'Total ($_totalItemCount items): ${PriceFormatter.format(_totalPrice)} • Free express shipping',
                            style: const TextStyle(
                              fontSize: 12,
                              color: Color(0xFF6E6E73),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    width: double.infinity,
                    height: 54,
                    child: ElevatedButton(
                      onPressed: isEmpty ? null : _handleCheckout,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF1D1D1F),
                        foregroundColor: Colors.white,
                        disabledBackgroundColor: const Color(0xFFE5E5EA),
                        disabledForegroundColor: const Color(0xFF8E8E93),
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                      child: const Text(
                        'Checkout',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.shopping_cart_outlined,
              size: 76,
              color: Colors.grey[350],
            ),
            const SizedBox(height: 16),
            const Text(
              'Your cart is empty',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: Color(0xFF1D1D1F),
              ),
            ),
            const SizedBox(height: 6),
            const Text(
              'Add items to start shopping',
              style: TextStyle(
                fontSize: 14,
                color: Color(0xFF86868B),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCartList() {
    return ListView.separated(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      itemCount: widget.cartItems.length,
      separatorBuilder: (_, __) => const Divider(
        height: 24,
        color: Color(0xFFF2F2F7),
      ),
      itemBuilder: (context, index) {
        final CartItem item = widget.cartItems[index];
        final Product product = item.product;
        final bool isDark = product.isDarkSurface;

        return Row(
          children: [
            Expanded(
              child: InkWell(
                onTap: () => _openProductDetail(product),
                borderRadius: BorderRadius.circular(14),
                child: Row(
                  children: [
                    Container(
                      width: 58,
                      height: 58,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(14),
                        gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [
                            product.gradientStart,
                            product.gradientEnd,
                          ],
                        ),
                      ),
                      child: Icon(
                        product.displayIcon,
                        size: 28,
                        color: isDark ? Colors.white : const Color(0xFF1D1D1F),
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            product.name,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w700,
                              color: Color(0xFF1D1D1F),
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            product.subtitle,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 12,
                              color: Color(0xFF86868B),
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            PriceFormatter.format(item.totalPrice),
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: Color(0xFF1D1D1F),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(width: 8),
            Container(
              decoration: BoxDecoration(
                color: const Color(0xFFF5F5F7),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    onPressed: () => _handleUpdateQuantity(product.id, -1),
                    icon: const Icon(Icons.remove_rounded, size: 18),
                    color: const Color(0xFF1D1D1F),
                    constraints: const BoxConstraints(
                      minWidth: 32,
                      minHeight: 32,
                    ),
                    padding: EdgeInsets.zero,
                    tooltip: 'Decrease quantity',
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 6),
                    child: Text(
                      '${item.quantity}',
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF1D1D1F),
                      ),
                    ),
                  ),
                  IconButton(
                    onPressed: () => _handleUpdateQuantity(product.id, 1),
                    icon: const Icon(Icons.add_rounded, size: 18),
                    color: const Color(0xFF1D1D1F),
                    constraints: const BoxConstraints(
                      minWidth: 32,
                      minHeight: 32,
                    ),
                    padding: EdgeInsets.zero,
                    tooltip: 'Increase quantity',
                  ),
                ],
              ),
            ),
            IconButton(
              onPressed: () => _handleRemoveItem(index),
              icon: const Icon(
                Icons.delete_outline_rounded,
                color: Color(0xFF8E8E93),
                size: 22,
              ),
              tooltip: 'Remove item',
            ),
          ],
        );
      },
    );
  }
}
