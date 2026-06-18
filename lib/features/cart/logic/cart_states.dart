import 'package:cart/features/cart/data/models/CartModel.dart';

abstract class CartState {}

class CartInitial extends CartState {}

class CartLoading extends CartState {}

class CartLoaded extends CartState {
  final List<CartModel> carts;
  final List<CartModel> filteredCarts;
  final List<CartProducts> addedProducts;
  final String searchQuery;
  final bool isLoadingMore;
  CartLoaded({
    required this.carts,
    required this.filteredCarts,
    required this.addedProducts,
    this.searchQuery = '',
    this.isLoadingMore = false,
  });
}

class CartError extends CartState {
  final String errorMessage;
  CartError({required this.errorMessage});
}
