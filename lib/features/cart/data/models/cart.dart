import 'package:cart/features/cart/data/models/cart_product.dart';
import 'package:cart/features/cart/domain/entities/cart.dart';

class CartsModel extends Carts {
  const CartsModel({
    required super.cartId,
    required super.products,
  });

  factory CartsModel.fromJson(Map<String, dynamic> json) {
    return CartsModel(
      cartId: json['id'] as int,
      products: (json['products'] as List<dynamic>)
          .map((productJson) => CartProductsModel.fromJson(productJson as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': cartId,
      'products': products.map((product) => (product as CartProductsModel).toJson()).toList(),
    };
  }
}