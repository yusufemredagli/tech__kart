import 'package:flutter/material.dart';
import '../models/product_model.dart';
import '../widgets/product_card.dart';
import '../widgets/search_box.dart';

class CategoriesScreen extends StatefulWidget {
  final List<ProductModel> products;
  final bool Function(int id) isFavorite;
  final void Function(ProductModel product) onOpenProduct;
  final void Function(ProductModel product) onAddToCart;
  final void Function(int id) onToggleFavorite;

  const CategoriesScreen({
    super.key,
    required this.products,
    required this.isFavorite,
    required this.onOpenProduct,
    required this.onAddToCart,
    required this.onToggleFavorite,
  });

  @override
  State<CategoriesScreen> createState() => _CategoriesScreenState();
}

class _CategoriesScreenState extends State<CategoriesScreen> {
  String searchText = '';
  String selectedCategory = 'Elektronik';

  @override
  Widget build(BuildContext context) {
    final categories = widget.products.map((e) => e.category).toSet().toList();

    final filteredProducts = widget.products.where((product) {
      final matchesCategory = product.category == selectedCategory;
      final matchesSearch = product.title
              .toLowerCase()
              .contains(searchText.toLowerCase()) ||
          product.description.toLowerCase().contains(searchText.toLowerCase());

      return matchesCategory && matchesSearch;
    }).toList();

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Kategorilere Göre Keşfet',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'İlgilendiğin kategoriye göre ürünleri filtrele ve hızlıca keşfet.',
            style: TextStyle(
              color: Color(0xff64748b),
              height: 1.6,
            ),
          ),
          const SizedBox(height: 16),
          SearchBox(
            hintText: 'Kategori içinde ara...',
            onChanged: (value) {
              setState(() {
                searchText = value;
              });
            },
          ),
          const SizedBox(height: 14),
          SizedBox(
            height: 44,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: categories.length,
              separatorBuilder: (_, __) => const SizedBox(width: 10),
              itemBuilder: (context, index) {
                final category = categories[index];
                final isSelected = selectedCategory == category;

                return ChoiceChip(
                  label: Text(category),
                  selected: isSelected,
                  onSelected: (_) {
                    setState(() {
                      selectedCategory = category;
                    });
                  },
                  showCheckmark: false,
                  selectedColor: const Color(0xff0f172a),
                  backgroundColor: Colors.white,
                  side: const BorderSide(color: Color(0xffe2e8f0)),
                  labelStyle: TextStyle(
                    color: isSelected ? Colors.white : const Color(0xff475569),
                    fontWeight: FontWeight.w700,
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 16),
          Expanded(
            child: filteredProducts.isEmpty
                ? const Center(
                    child: Text(
                      'Bu kategori için sonuç bulunamadı.',
                      style: TextStyle(
                        color: Color(0xff64748b),
                        fontSize: 15,
                      ),
                    ),
                  )
                : GridView.builder(
                    itemCount: filteredProducts.length,
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      mainAxisSpacing: 14,
                      crossAxisSpacing: 14,
                      childAspectRatio: 0.60,
                    ),
                    itemBuilder: (context, index) {
                      final product = filteredProducts[index];

                      return ProductCard(
                        product: product,
                        isFavorite: widget.isFavorite(product.id),
                        onTap: () => widget.onOpenProduct(product),
                        onFavoriteToggle: () =>
                            widget.onToggleFavorite(product.id),
                        onAddToCart: () => widget.onAddToCart(product),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}