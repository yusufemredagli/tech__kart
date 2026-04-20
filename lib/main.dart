import 'package:flutter/material.dart';
import 'data/product_data.dart';
import 'models/product_model.dart';
import 'screens/detail_screen.dart';
import 'screens/main_navigation_screen.dart';

void main() {
  runApp(const TechKartApp());
}

class TechKartApp extends StatefulWidget {
  const TechKartApp({super.key});

  @override
  State<TechKartApp> createState() => _TechKartAppState();
}

class _TechKartAppState extends State<TechKartApp> {
  final Set<int> favoriteIds = {};
  final Map<int, int> cartQuantities = {};

  bool isFavorite(int id) {
    return favoriteIds.contains(id);
  }

  void toggleFavorite(int id) {
    setState(() {
      if (favoriteIds.contains(id)) {
        favoriteIds.remove(id);
      } else {
        favoriteIds.add(id);
      }
    });
  }

  void addToCart(ProductModel product) {
    setState(() {
      cartQuantities.update(
        product.id,
        (value) => value + 1,
        ifAbsent: () => 1,
      );
    });
  }

  void increaseQuantity(int id) {
    setState(() {
      cartQuantities.update(id, (value) => value + 1);
    });
  }

  void decreaseQuantity(int id) {
    setState(() {
      final current = cartQuantities[id];
      if (current == null) return;

      if (current <= 1) {
        cartQuantities.remove(id);
      } else {
        cartQuantities[id] = current - 1;
      }
    });
  }

  void removeFromCart(int id) {
    setState(() {
      cartQuantities.remove(id);
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'TechKart',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xfff5f7fb),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xff1d4ed8),
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xfff5f7fb),
          foregroundColor: Color(0xff0f172a),
          elevation: 0,
          scrolledUnderElevation: 0,
        ),
        navigationBarTheme: NavigationBarThemeData(
          backgroundColor: Colors.white,
          indicatorColor: const Color(0xffdbeafe),
          labelTextStyle: WidgetStateProperty.all(
            const TextStyle(fontWeight: FontWeight.w700),
          ),
        ),
      ),
      home: MainNavigationScreen(
        products: sampleProducts,
        favoriteIds: favoriteIds,
        cartQuantities: cartQuantities,
        isFavorite: isFavorite,
        onToggleFavorite: toggleFavorite,
        onAddToCart: addToCart,
        onIncreaseQuantity: increaseQuantity,
        onDecreaseQuantity: decreaseQuantity,
        onRemoveFromCart: removeFromCart,
      ),
      onGenerateRoute: (settings) {
        if (settings.name == DetailScreen.routeName) {
          final product = settings.arguments as ProductModel;

          return MaterialPageRoute(
            builder: (_) => DetailScreen(
              product: product,
              onAddToCart: () => addToCart(product),
              onToggleFavorite: () => toggleFavorite(product.id),
              isFavorite: isFavorite,
            ),
          );
        }

        return null;
      },
    );
  }
}