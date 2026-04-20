import 'package:flutter/material.dart';
import '../models/product_model.dart';
import '../widgets/empty_state_box.dart';

class CartScreen extends StatelessWidget {
  final List<ProductModel> products;
  final Map<int, int> cartQuantities;
  final void Function(int id) onIncreaseQuantity;
  final void Function(int id) onDecreaseQuantity;
  final void Function(int id) onRemoveFromCart;

  const CartScreen({
    super.key,
    required this.products,
    required this.cartQuantities,
    required this.onIncreaseQuantity,
    required this.onDecreaseQuantity,
    required this.onRemoveFromCart,
  });

  @override
  Widget build(BuildContext context) {
    final cartProducts = products
        .where((product) => cartQuantities.containsKey(product.id))
        .toList();

    final total = cartProducts.fold<double>(
      0,
      (sum, product) => sum + (product.price * cartQuantities[product.id]!),
    );

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 16),
      child: cartProducts.isEmpty
          ? const EmptyStateBox(
              icon: Icons.shopping_cart_outlined,
              title: 'Sepetin şu an boş',
              subtitle:
                  'Ana sayfadaki ürünleri sepete ekleyerek burada görüntüleyebilirsin.',
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Sepetim',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  '${cartProducts.length} farklı ürün sepette bulunuyor.',
                  style: const TextStyle(
                    color: Color(0xff64748b),
                  ),
                ),
                const SizedBox(height: 16),
                Expanded(
                  child: ListView.separated(
                    itemCount: cartProducts.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 12),
                    itemBuilder: (context, index) {
                      final product = cartProducts[index];
                      final quantity = cartQuantities[product.id]!;
                      final itemTotal = product.price * quantity;

                      return Container(
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(22),
                          border: Border.all(color: const Color(0xffe5e7eb)),
                        ),
                        child: Row(
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(16),
                              child: Image.network(
                                product.imageUrl,
                                width: 84,
                                height: 84,
                                fit: BoxFit.cover,
                              ),
                            ),
                            const SizedBox(width: 14),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    product.title,
                                    style: const TextStyle(
                                      fontWeight: FontWeight.w800,
                                      fontSize: 15,
                                    ),
                                  ),
                                  const SizedBox(height: 6),
                                  Text(
                                    product.category,
                                    style: const TextStyle(
                                      color: Color(0xff64748b),
                                    ),
                                  ),
                                  const SizedBox(height: 10),
                                  Text(
                                    '₺${itemTotal.toStringAsFixed(2)}',
                                    style: const TextStyle(
                                      color: Color(0xff1d4ed8),
                                      fontWeight: FontWeight.w800,
                                      fontSize: 16,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Column(
                              children: [
                                IconButton(
                                  onPressed: () => onRemoveFromCart(product.id),
                                  icon: const Icon(
                                    Icons.delete_outline_rounded,
                                    color: Colors.red,
                                  ),
                                ),
                                Row(
                                  children: [
                                    _CartActionButton(
                                      icon: Icons.remove,
                                      onTap: () =>
                                          onDecreaseQuantity(product.id),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 10,
                                      ),
                                      child: Text(
                                        quantity.toString(),
                                        style: const TextStyle(
                                          fontWeight: FontWeight.w800,
                                        ),
                                      ),
                                    ),
                                    _CartActionButton(
                                      icon: Icons.add,
                                      onTap: () =>
                                          onIncreaseQuantity(product.id),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 16),
                Container(
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: const Color(0xff0f172a),
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          const Text(
                            'Toplam Tutar',
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 15,
                            ),
                          ),
                          const Spacer(),
                          Text(
                            '₺${total.toStringAsFixed(2)}',
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w800,
                              fontSize: 22,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 14),
                      SizedBox(
                        width: double.infinity,
                        child: FilledButton(
                          style: FilledButton.styleFrom(
                            backgroundColor: Colors.white,
                            foregroundColor: const Color(0xff0f172a),
                            padding: const EdgeInsets.symmetric(vertical: 15),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                          ),
                          onPressed: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text(
                                  'Bu eğitim projesinde ödeme işlemi simülasyondur.',
                                ),
                              ),
                            );
                          },
                          child: const Text(
                            'Siparişi Tamamla',
                            style: TextStyle(
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
    );
  }
}

class _CartActionButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;

  const _CartActionButton({
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        width: 32,
        height: 32,
        decoration: BoxDecoration(
          color: const Color(0xfff8fafc),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: const Color(0xffe2e8f0)),
        ),
        child: Icon(icon, size: 16),
      ),
    );
  }
}