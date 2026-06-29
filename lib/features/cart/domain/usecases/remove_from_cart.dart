import 'package:cart/core/errors/failure.dart';
import 'package:cart/features/cart/domain/repo/cart_repository.dart';
import 'package:dartz/dartz.dart';

class RemoveFromCartUseCase {
  final CartRepository repo;
  RemoveFromCartUseCase({required this.repo});

  Future<Either<Failure,Unit>> call({required int productId}) async {
    return await repo.removeFromCart(productId: productId);
  }
}