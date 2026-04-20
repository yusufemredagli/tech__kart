import 'package:flutter/material.dart';
import '../models/product_model.dart';
import '../widgets/gradient_banner.dart';
import '../widgets/product_card.dart';
import '../widgets/search_box.dart';

class HomeScreen extends StatefulWidget {
  final List<ProductModel> products;
  final bool Function(int id) isFavorite;
  final void Function(ProductModel product) onOpenProduct;
  final void Function(ProductModel product) onAddToCart;
  final void Function(int id) onToggleFavorite;

  const HomeScreen({
    super.key,
    required this.products,
    required this.isFavorite,
    required this.onOpenProduct,
    required this.onAddToCart,
    required this.onToggleFavorite,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String searchText = '';
  String selectedCategory = 'Tümü';

  @override
  Widget build(BuildContext context) {
    final categories = [
      'Tümü',
      ...widget.products.map((e) => e.category).toSet(),
    ];

    final filteredProducts = widget.products.where((product) {
      final matchesSearch = product.title
              .toLowerCase()
              .contains(searchText.toLowerCase()) ||
          product.category.toLowerCase().contains(searchText.toLowerCase());

      final matchesCategory = selectedCategory == 'Tümü'
          ? true
          : product.category == selectedCategory;

      return matchesSearch && matchesCategory;
    }).toList();

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const GradientBanner(),
          const SizedBox(height: 18),
          SearchBox(
            onChanged: (value) {
              setState(() {
                searchText = value;
              });
            },
          ),
          const SizedBox(height: 14),
          SizedBox(
            height: 42,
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
                  selectedColor: const Color(0xffdbeafe),
                  backgroundColor: Colors.white,
                  side: const BorderSide(color: Color(0xffe2e8f0)),
                  labelStyle: TextStyle(
                    color: isSelected
                        ? const Color(0xff1d4ed8)
                        : const Color(0xff475569),
                    fontWeight: FontWeight.w700,
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 18),
          Row(
            children: [
              const Text(
                'Öne Çıkan Ürünler',
                style: TextStyle(
                  fontWeight: FontWeight.w800,
                  fontSize: 20,
                ),
              ),
              const Spacer(),
              Text(
                '${filteredProducts.length} ürün',
                style: const TextStyle(
                  color: Color(0xff64748b),
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Expanded(
            child: GridView.builder(
              itemCount: filteredProducts.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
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
                  onFavoriteToggle: () => widget.onToggleFavorite(product.id),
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