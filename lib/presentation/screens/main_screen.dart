import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'menu_tab_screen.dart';
import 'cart_screen.dart';
import '../providers/cart_provider.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    final cartProvider = Provider.of<CartProvider>(context);

    final screens = [
      MenuTabScreen(onAddToCart: cartProvider.add),
      const CartScreen(),
    ];

    return Scaffold(
      body: IndexedStack(index: _currentIndex, children: screens),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentIndex,
        onDestinationSelected: (i) => setState(() => _currentIndex = i),
        destinations: [
          const NavigationDestination(icon: Icon(Icons.restaurant_menu), label: 'Cardápio'),
          NavigationDestination(
            icon: Badge(
              label: Text('${cartProvider.items.length}'),
              isLabelVisible: cartProvider.items.isNotEmpty,
              child: const Icon(Icons.shopping_bag_outlined),
            ),
            selectedIcon: const Icon(Icons.shopping_bag),
            label: 'Carrinho',
          ),
        ],
      ),
    );
  }
}