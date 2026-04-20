import 'package:flutter/material.dart';
import '../models/product_model.dart';
import '../widgets/empty_state_box.dart';
import '../widgets/product_card.dart';

class FavoritesScreen extends StatelessWidget {
  final List<ProductModel> products;
  final Set<int> favoriteIds;
  final bool Function(int id) isFavorite;
  final void Function(ProductModel product) onOpenProduct;
  final void Function(ProductModel product) onAddToCart;
  final void Function(int id) onToggleFavorite;

  const FavoritesScreen({
    super.key,
    required this.products,
    required this.favoriteIds,
    required this.isFavorite,
    required this.onOpenProduct,
    required this.onAddToCart,
    required this.onToggleFavorite,
  });

  @override
  Widget build(BuildContext context) {
    final favoriteProducts =
        products.where((product) => favoriteIds.contains(product.id)).toList();

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 0),
      child: favoriteProducts.isEmpty
          ? const EmptyStateBox(
              icon: Icons.favorite_border_rounded,
              title: 'Henüz favori ürün yok',
              subtitle:
                  'Beğendiğin ürünleri kalp ikonuyla favorilere ekleyebilirsin.',
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Favori Ürünlerin',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  '${favoriteProducts.length} ürün favorilerinde kayıtlı.',
                  style: const TextStyle(
                    color: Color(0xff64748b),
                  ),
                ),
                const SizedBox(height: 16),
                Expanded(
                  child: GridView.builder(
                    itemCount: favoriteProducts.length,
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      mainAxisSpacing: 14,
                      crossAxisSpacing: 14,
                      childAspectRatio: 0.60,
                    ),
                    itemBuilder: (context, index) {
                      final product = favoriteProducts[index];

                      return ProductCard(
                        product: product,
                        isFavorite: isFavorite(product.id),
                        onTap: () => onOpenProduct(product),
                        onFavoriteToggle: () => onToggleFavorite(product.id),
                        onAddToCart: () => onAddToCart(product),
                      );
                    },
                  ),
                ),
              ],
            ),
    );
  }
}