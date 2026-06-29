import 'package:cart/features/cart/data/models/cart.dart';
import 'package:cart/features/cart/domain/entities/cart_pagination.dart';

class CartPaginationModel extends CartPagination {
  const CartPaginationModel({
    required super.carts,
    required super.total,
    required super.skip,
    required super.limit,
  });

  factory CartPaginationModel.fromJson(Map<String, dynamic> json) {
    return CartPaginationModel(
      carts: (json['carts'] as List<dynamic>)
          .map((cartJson) => CartsModel.fromJson(cartJson as Map<String, dynamic>))
          .toList(),
      total: json['total'] as int,
      skip: json['skip'] as int,
      limit: json['limit'] as int,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'carts': carts.map((cart) => (cart as CartsModel).toJson()).toList(),
      'total': total,
    };
  }
}