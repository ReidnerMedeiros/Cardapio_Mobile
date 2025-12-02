// lib/presentation/screens/menu_tab_screen.dart

import 'package:flutter/material.dart';
import 'package:cardapio_mobile/data/menu_mock_data.dart';
import 'package:cardapio_mobile/domain/entities/product.dart';
import 'package:cardapio_mobile/presentation/widgets/product_card.dart';

class MenuTabScreen extends StatelessWidget {
  final Function(Product) onAddToCart;

  const MenuTabScreen({super.key, required this.onAddToCart});

  static const List<String> categories = [
    'Burgers',
    'Acompanhamentos',
    'Bebidas',
  ];

  static const List<IconData> icons = [
    Icons.lunch_dining,
    Icons.fastfood,
    Icons.local_drink,
  ];

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        body: NestedScrollView(
          headerSliverBuilder: (context, innerBoxIsScrolled) => [
            SliverAppBar(
              expandedHeight: 220.0,
              floating: false,
              pinned: true,
              flexibleSpace: FlexibleSpaceBar(
                collapseMode: CollapseMode.parallax,
                background: Stack(
                  fit: StackFit.expand,
                  children: [
                    // IMAGEM DO BANNER
                    Image.asset(
                      'assets/images/banner_burger.jpg',
                      fit: BoxFit.cover,
                    ),
                    // Gradiente escuro
                    Container(
                      decoration: const BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [Colors.transparent, Colors.black54],
                          stops: [0.4, 1.0],
                        ),
                      ),
                    ),
                    // Título
                    const Positioned(
                      bottom: 70,
                      left: 20,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Bem-vindo!',
                            style: TextStyle(fontSize: 18, color: Colors.white70),
                          ),
                          SizedBox(height: 4),
                          Text(
                            'Burger & Grill',
                            style: TextStyle(
                              fontSize: 36,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                              shadows: [
                                Shadow(offset: Offset(2, 2), blurRadius: 8, color: Colors.black45),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              backgroundColor: Colors.orange[800],
              bottom: TabBar(
                indicatorColor: Colors.white,
                labelColor: Colors.white,
                unselectedLabelColor: Colors.white70,
                tabs: List.generate(
                  3,
                  (i) => Tab(text: categories[i], icon: Icon(icons[i])),
                ),
              ),
            ),
          ],
          body: TabBarView(
            children: categories.map((category) => _buildList(category)).toList(),
          ),
        ),
      ),
    );
  }

  Widget _buildList(String category) {
    final items = menuData.where((p) => p.category == category).toList();

    if (items.isEmpty) {
      return const Center(child: Text('Nada aqui ainda', style: TextStyle(color: Colors.grey)));
    }

    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(16, 24, 16, 100),
      itemCount: items.length,
      itemBuilder: (_, i) => Padding(
        padding: const EdgeInsets.only(bottom: 16),
        child: ProductCard(
          product: items[i],
          onAdd: () => onAddToCart(items[i]),
        ),
      ),
    );
  }
}