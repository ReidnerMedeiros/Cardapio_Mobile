// lib/presentation/providers/cart_provider.dart

import 'package:flutter/material.dart';
import 'package:cardapio_mobile/domain/entities/product.dart';

class CartProvider extends ChangeNotifier {
  // Lista privada de itens no carrinho
  final List<Product> _items = [];

  // Getter público imutável (ninguém consegue alterar a lista diretamente)
  List<Product> get items => List.unmodifiable(_items);

  // Quantidade total de itens (útil pro badge da navbar)
  int get itemCount => _items.length;

  // Valor total do carrinho
  double get total => _items.fold(
        0.0,
        (previousValue, product) => previousValue + product.price,
      );

  // Adiciona um produto (permite adicionar a mesma quantidade várias vezes)
  void add(Product product) {
    _items.add(product);
    notifyListeners();
  }

  // Remove um item específico pelo índice
  void removeAt(int index) {
    if (index >= 0 && index < _items.length) {
      _items.removeAt(index);
      notifyListeners();
    }
  }

  // Remove todas as ocorrências de um produto específico (opcional, mas útil)
  void removeProduct(Product product) {
    _items.removeWhere((item) => item.id == product.id);
    notifyListeners();
  }

  // Limpa completamente o carrinho – usado ao finalizar o pedido
  void clear() {
    if (_items.isNotEmpty) {
      _items.clear();
      notifyListeners();
    }
  }

  // Verifica se um produto já está no carrinho
  bool contains(Product product) => _items.any((item) => item.id == product.id);

  // (Opcional) Quantidade de um produto específico no carrinho
  int quantityOf(Product product) =>
      _items.where((item) => item.id == product.id).length;
}