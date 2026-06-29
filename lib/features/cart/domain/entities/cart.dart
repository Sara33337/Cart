import 'package:cart/features/cart/domain/entities/cart_product.dart';
import 'package:equatable/equatable.dart';

class Carts extends Equatable {
  final int cartId;
  final List<CartProducts> products;

  const Carts({required this.cartId, required this.products});

  Carts copyWith({int? cartId, List<CartProducts>? products}) {
    return Carts(
      cartId: cartId ?? this.cartId,
      products: products ?? this.products,
    );
  }

  @override
  List<Object?> get props => [cartId, products];
}
