import 'package:cart/core/errors/failure.dart';
import 'package:cart/features/cart/domain/entities/cart_pagination.dart';
import 'package:cart/features/cart/domain/repo/cart_repository.dart';
import 'package:dartz/dartz.dart';

class SearchCartUseCase{
  final CartRepository repo;
  SearchCartUseCase({required this.repo});
  Future<Either<Failure , CartPagination>> call({required String query , required int skip , required int limit}) async {
    return await repo.searchCart(query: query, skip: skip, limit: limit);
  }
}