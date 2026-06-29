// class CartResponse {
//   final List<CartModel> carts;
//   final int total;

//   CartResponse({required this.carts, required this.total});

//   factory CartResponse.fromJson(Map<String, dynamic> jsonData) {
//     List<CartModel> carts = (jsonData['carts'] as List)
//         .map((cart) => CartModel.fromJson(cart as Map<String, dynamic>))
//         .toList();
//     return CartResponse(total: jsonData['total'] ?? 0, carts: carts);
//   }
// }

// class CartModel {
//   final int cartId;
//   final List<CartProducts> products;

//   CartModel({required this.cartId, required this.products});

//   factory CartModel.fromJson(Map<String, dynamic> jsonData) {
//     var productsFromJson = jsonData['products'] as List;

//     List<CartProducts> productList = productsFromJson.map((product) {
//       return CartProducts.fromJson(product as Map<String, dynamic>);
//     }).toList();

//     return CartModel(cartId: jsonData['id'], products: productList);
//   }
// }

// class CartProducts {
//   final int productId;
//   final String productTitle;
//   final double price;
//   final int quantity;
//   final double total;
//   final double discountPercentage;
//   final double discountedTotal;
//   final String thumbnail;
//   String status;

//   CartProducts({
//     required this.productId,
//     required this.productTitle,
//     required this.price,
//     required this.quantity,
//     required this.total,
//     required this.discountedTotal,
//     required this.discountPercentage,
//     required this.thumbnail,
//     required this.status,
//   });

//   factory CartProducts.fromJson(Map<String, dynamic> jsonData) {
//     return CartProducts(
//       productId: jsonData['id'],
//       productTitle: jsonData['title'],
//       price: (jsonData['price'] as num).toDouble(),
//       quantity: jsonData['quantity'],
//       total: (jsonData['total'] as num).toDouble(),
//       discountPercentage: (jsonData['discountPercentage'] as num).toDouble(),
//       discountedTotal: (jsonData['discountedTotal'] as num).toDouble(),
//       thumbnail:
//           jsonData['thumbnail'] ??
//           'https://via.placeholder.com/150',
//       status: "Add",
//     );
//   }
// }

import 'package:cart/features/cart/domain/entities/cart_product.dart';

class CartProductsModel extends CartProducts {
    const CartProductsModel({
    required super.productId,
    required super.productTitle,
    required super.price,
    required super.quantity,
    required super.total,
    required super.discountedTotal,
    required super.discountPercentage,
    required super.thumbnail,
  
  });

  factory CartProductsModel.fromJson(Map<String, dynamic> jsonData) {
    return CartProductsModel(
      productId: jsonData['id'] as int,
      productTitle: jsonData['title'] as String,
      price: (jsonData['price'] as num).toDouble(),
      quantity: jsonData['quantity'] as int,
      total: (jsonData['total'] as num).toDouble(),
      discountPercentage: (jsonData['discountPercentage'] as num).toDouble(),
      discountedTotal: (jsonData['discountedTotal'] as num).toDouble(),
      thumbnail: jsonData['thumbnail'] as String? ?? 'https://via.placeholder.com/150',
   
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': productId,
      'title': productTitle,
      'price': price,
      'quantity': quantity,
      'total': total,
      'discountPercentage': discountPercentage,
      'discountedTotal': discountedTotal,
      'thumbnail': thumbnail,
    };
  }
}