import 'package:flutter/material.dart';
import '../models/product_model.dart';
import 'cart_screen.dart';
import 'categories_screen.dart';
import 'favorites_screen.dart';
import 'home_screen.dart';
import 'detail_screen.dart';

class MainNavigationScreen extends StatefulWidget {
  final List<ProductModel> products;
  final Set<int> favoriteIds;
  final Map<int, int> cartQuantities;
  final bool Function(int id) isFavorite;
  final void Function(int id) onToggleFavorite;
  final void Function(ProductModel product) onAddToCart;
  final void Function(int id) onIncreaseQuantity;
  final void Function(int id) onDecreaseQuantity;
  final void Function(int id) onRemoveFromCart;

  const MainNavigationScreen({
    super.key,
    required this.products,
    required this.favoriteIds,
    required this.cartQuantities,
    required this.isFavorite,
    required this.onToggleFavorite,
    required this.onAddToCart,
    required this.onIncreaseQuantity,
    required this.onDecreaseQuantity,
    required this.onRemoveFromCart,
  });

  @override
  State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  int currentIndex = 0;

  int get cartCount => widget.cartQuantities.values.fold(0, (a, b) => a + b);

  String get pageTitle {
    switch (currentIndex) {
      case 1:
        return 'Kategoriler';
      case 2:
        return 'Favoriler';
      case 3:
        return 'Sepet';
      default:
        return 'TechKart';
    }
  }

  void openProduct(ProductModel product) {
    Navigator.pushNamed(
      context,
      DetailScreen.routeName,
      arguments: product,
    );
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      HomeScreen(
        products: widget.products,
        isFavorite: widget.isFavorite,
        onOpenProduct: openProduct,
        onAddToCart: widget.onAddToCart,
        onToggleFavorite: widget.onToggleFavorite,
      ),
      CategoriesScreen(
        products: widget.products,
        isFavorite: widget.isFavorite,
        onOpenProduct: openProduct,
        onAddToCart: widget.onAddToCart,
        onToggleFavorite: widget.onToggleFavorite,
      ),
      FavoritesScreen(
        products: widget.products,
        favoriteIds: widget.favoriteIds,
        isFavorite: widget.isFavorite,
        onOpenProduct: openProduct,
        onAddToCart: widget.onAddToCart,
        onToggleFavorite: widget.onToggleFavorite,
      ),
      CartScreen(
        products: widget.products,
        cartQuantities: widget.cartQuantities,
        onIncreaseQuantity: widget.onIncreaseQuantity,
        onDecreaseQuantity: widget.onDecreaseQuantity,
        onRemoveFromCart: widget.onRemoveFromCart,
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text(
          pageTitle,
          style: const TextStyle(fontWeight: FontWeight.w800),
        ),
        centerTitle: false,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                IconButton(
                  onPressed: () {
                    setState(() {
                      currentIndex = 3;
                    });
                  },
                  icon: const Icon(Icons.shopping_bag_outlined),
                ),
                if (cartCount > 0)
                  Positioned(
                    right: 4,
                    top: 6,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 7,
                        vertical: 3,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.red,
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: Text(
                        cartCount.toString(),
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 11,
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
      body: IndexedStack(
        index: currentIndex,
        children: pages,
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: currentIndex,
        onDestinationSelected: (index) {
          setState(() {
            currentIndex = index;
          });
        },
        height: 74,
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home_rounded),
            label: 'Ana Sayfa',
          ),
          NavigationDestination(
            icon: Icon(Icons.grid_view_outlined),
            selectedIcon: Icon(Icons.grid_view_rounded),
            label: 'Kategoriler',
          ),
          NavigationDestination(
            icon: Icon(Icons.favorite_border_rounded),
            selectedIcon: Icon(Icons.favorite_rounded),
            label: 'Favoriler',
          ),
          NavigationDestination(
            icon: Icon(Icons.shopping_cart_outlined),
            selectedIcon: Icon(Icons.shopping_cart_rounded),
            label: 'Sepet',
          ),
        ],
      ),
    );
  }
}