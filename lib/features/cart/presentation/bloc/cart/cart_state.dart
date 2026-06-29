part of 'cart_cubit.dart';

sealed class CartState extends Equatable {
  const CartState();

  @override
  List<Object> get props => [];
}

final class CartInitial extends CartState {}

final class CartLoading extends CartState {}

final class CartLoaded extends CartState {
  final List<Carts> carts;
  final List<Carts> filteredCarts;
  final String searchQuery;
  final bool isLoadingMore;

  const CartLoaded({
    required this.carts,
    required this.filteredCarts,
    this.searchQuery = '',
    this.isLoadingMore = false,
  });

  CartLoaded copyWith({
    List<Carts>? carts,
    List<Carts>? filteredCarts,
    String? searchQuery,
    bool? isLoadingMore,
  }) {
    return CartLoaded(
      carts: carts ?? this.carts,
      filteredCarts: filteredCarts ?? this.filteredCarts,
      searchQuery: searchQuery ?? this.searchQuery,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
    );
  }

  @override
  List<Object> get props => [carts, filteredCarts, searchQuery, isLoadingMore];
}

final class CartError extends CartState {
  final String errorMessage;
  const CartError({required this.errorMessage});

  @override
  List<Object> get props => [errorMessage];
}