import 'package:equatable/equatable.dart';

class CartProducts extends Equatable {
  final int productId;
  final String productTitle;
  final double price;
  final int quantity;
  final double total;
  final double discountPercentage;
  final double discountedTotal;
  final String thumbnail;


  const CartProducts({
    required this.productId,
    required this.productTitle,
    required this.price,
    required this.quantity,
    required this.total,
    required this.discountedTotal,
    required this.discountPercentage,
    required this.thumbnail,

  });


  @override
  List<Object?> get props => [
        productId,
        productTitle,
        price,
        quantity,
        total,
        discountedTotal,
        discountPercentage,
        thumbnail,
 
      ];
}