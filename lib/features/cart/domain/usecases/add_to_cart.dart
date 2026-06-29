import 'package:cart/core/errors/failure.dart';
import 'package:cart/features/cart/domain/entities/cart_product.dart';
import 'package:cart/features/cart/domain/repo/cart_repository.dart';
import 'package:dartz/dartz.dart';

class AddToCartUseCase {
  final CartRepository repo;
  AddToCartUseCase({required this.repo});

  Future<Either<Failure, Unit>> call({required CartProducts product}) async {
    return await repo.addToCart(product: product);
  }
}