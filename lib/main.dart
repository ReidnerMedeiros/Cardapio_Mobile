import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'presentation/providers/cart_provider.dart';
import 'presentation/screens/main_screen.dart';
import 'presentation/screens/checkout_screen.dart';

void main() {
  runApp(const CardapioApp());
}

class CardapioApp extends StatelessWidget {
  const CardapioApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => CartProvider(),
      child: MaterialApp(
        title: 'Cardápio Mobile',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          primarySwatch: Colors.orange,
          useMaterial3: true,
          scaffoldBackgroundColor: Colors.grey[50],
        ),
        initialRoute: '/',
        routes: {
          '/': (_) => const MainScreen(),
          '/checkout': (_) => const CheckoutScreen(),
        },
      ),
    );
  }
}