import 'package:cart/core/errors/failure.dart';
import 'package:cart/features/cart/domain/entities/cart_pagination.dart';
import 'package:cart/features/cart/domain/repo/cart_repository.dart';
import 'package:dartz/dartz.dart';

class GetCartsUseCase {
  final CartRepository repo;
  GetCartsUseCase({required this.repo});

  Future<Either<Failure , CartPagination>> call(GetCartsParams params) async {
    return await repo.getCarts(skip: params.skip, limit: params.limit);
  }
}

class GetCartsParams {
  final int limit;
  final int skip;

  GetCartsParams({required this.limit, required this.skip});
}