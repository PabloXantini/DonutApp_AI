import 'package:flutter/material.dart';
import '../models/cart_model.dart';

class CartProvider extends InheritedNotifier<CartModel> {
  const CartProvider({
    super.key,
    required CartModel notifier,
    required super.child,
  }) : super(notifier: notifier);

  static CartModel of(BuildContext context) {
    return context.dependOnInheritedWidgetOfExactType<CartProvider>()!.notifier!;
  }
}

class CartStateWidget extends StatefulWidget {
  final Widget child;

  const CartStateWidget({super.key, required this.child});

  @override
  State<CartStateWidget> createState() => _CartStateWidgetState();
}

class _CartStateWidgetState extends State<CartStateWidget> {
  final CartModel _cartModel = CartModel();

  @override
  void dispose() {
    _cartModel.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return CartProvider(
      notifier: _cartModel,
      child: widget.child,
    );
  }
}
