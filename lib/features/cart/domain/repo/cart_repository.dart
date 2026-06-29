import 'package:cart/core/errors/failure.dart';
import 'package:cart/features/cart/domain/entities/cart_pagination.dart';
import 'package:cart/features/cart/domain/entities/cart_product.dart';
import 'package:dartz/dartz.dart';

abstract class CartRepository {
  Future<Either<Failure, CartPagination>> getCarts({required int skip, required int limit});
  Future<Either<Failure, Unit>> addToCart({required CartProducts product});
  Future<Either<Failure, Unit>> removeFromCart({required int productId});
  Future<Either<Failure , CartPagination>> searchCart({required String query , required int skip , required int limit});
}