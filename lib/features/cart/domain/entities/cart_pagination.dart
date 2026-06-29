import 'package:cart/features/cart/domain/entities/cart.dart';
import 'package:equatable/equatable.dart';

class CartPagination extends Equatable {
  final List<Carts> carts;
  final int total;
  final int skip;
  final int limit;
  const CartPagination({required this.carts, required this.total , required this.skip , required this.limit});
  @override
  List<Object?> get props => [carts, total, skip, limit];
}